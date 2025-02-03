From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Add Thinkpad NXP1001 NFC support using libnfc-nci and PC/SC
Date: Mon, 03 Feb 2025 15:36:01 +0000
Message-ID: <379118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379118
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds a new NFC stack based on the NXP libnfc-nci userland, an ACPI-configured kernel driver, and a pcscd-lite module for easy use.

This module specifically targets the NFC chipset commonly found in Lenovo Thinkpads, the NXP `NXP1001` module. Unfortunately this chipset has no proper support in either `libnfc` or `neard` (i.e. the upstream Linux kernel).

The implementation and configuration has been engineered in a community effort over a few years. For details, please refer to https://github.com/nfc-tools/libnfc/issues/455 , specifically https://github.com/nfc-tools/libnfc/issues/455#issuecomment-2210704361 , https://github.com/nfc-tools/libnfc/issues/455#issuecomment-2221979571 , and https://github.com/nfc-tools/libnfc/issues/455#issuecomment-2229756225 for my implementation.

The PR adds the following new packages / modules:
- **linuxPackages.nxp-pn5xx: init at 0.4-unstable**: The kernel driver, sourced from https://github.com/jr64/nxp-pn5xx , which in turn is a fork of the original sources by NXP (https://github.com/NXPNFCLinux/nxp-pn5xx), with the added capability of automatic hardware configuration via the ACPI tables, and updates for compilation with modern recent kernel version.
- **libnfc-nci: init at 2.4.1-unstable**: The userland library which interfaces the kernel driver, sourced from https://github.com/StarGate01/linux_libnfc-nci/ . This is a fork of the original NXP library (https://github.com/NXPNFCLinux/linux_libnfc-nci) with quite a few patches and configurations from the community and myself, in order to make the library work properly for the Lenovo chipset.
- **ifdnfc-nci: init at 0.2.1**: The pcsc-lite IFD handler to expose the NFC chip as a PC/SC compliant reader for APDU exchange. Sourced from https://github.com/StarGate01/ifdnfc-nci , uses the modified libnfc-nci library. This enables other applications like Firefox, Yubico Authenticator, and KeePassXC to use the NFC chip as NFC a smartcard reader.
- **pcscd: allow multiple readerConfig entries**: Does what it says. This is used by the nixos module to automatically add the IFD handler to the pscs-lite configuration file.
- **nixos/nfc-nci: init**: Adds a new NixOS module to enable and configure this entire stack et once via `config.hardware.nfc-nci`. It sets up:
  - Blacklisted (conflicting) kernel modules: `nxp_nci_i2c` and `nxp_nci` (default, configurable via `config.hardware.nfc-nci.blacklistedKernelModules`
  - libnfc-nci required configuration files at `/etc/libnfc-{nci,nxp-init,nxp-pn547,nxp-pn548}.conf`, with the values taken from `config.hardware.nfc-nci.settings.{nci,init,pn54x}`, respectively. The default values provide a sane configuration for the Lenovo module.
  - Udev rules for the `/dev/pn544` device node, this rule is exposed by the kernel package.
  - Add the kernel module to the list of loaded modules and enable it
  - Set up the pcsc-lite IFD handler, this can be controlled by `config.hardware.nfc-nci.enableIFD`.
  - Set up a systemd rule to recover the NFC module from hibernation-induced powerdown

I do realize this is quite a big PR, and I invite the community and also all the people from https://github.com/nfc-tools/libnfc/issues/455 to critique and improve this PR.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [x] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/379118
base-commit: 04757606e597e26183eda1c631fa049e569bb548
