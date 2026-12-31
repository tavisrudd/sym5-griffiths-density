SOURCE := sym5_griffiths_density
# toolchain/ holds only the flake files, so Nix does not copy the paper into its store.
SHELL_ENV ?= nix develop 'path:./toolchain\#manuscript' -c
DETECTOR_ENV ?= nix develop 'path:./toolchain\#detector' -c

.PHONY: all manuscript check release-check detector-check
all: manuscript
manuscript:
	$(SHELL_ENV) python3 verification/check-manuscript.py --update
check:
	$(SHELL_ENV) bash verification/replay.sh
	$(SHELL_ENV) python3 verification/check-claims.py
release-check: check
	$(SHELL_ENV) python3 verification/check-manuscript.py
detector-check:
	$(DETECTOR_ENV) bash verification/replay.sh --detector
