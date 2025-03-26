From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Wed, 26 Mar 2025 04:13:43 +0000
Message-ID: <393287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR aims to re-introduce support for booting the multiboot binary we build as part of the Xen package so that compatible bootloaders may use the Xen bootspec extension to build BIOS-bootable Xen dom0 configurations for a NixOS system. This change does not interfere in any way with the current ability to build and boot EFI-based Xen dom0 nixos systems.

It also includes changes to the Limine bootloader module to support the Xen bootspec extension, allowing booting on BIOS-based systems.

In summary, these changes:
 - Add an uncompressed multiboot binary for the Xen dom0 kernel to the `boot` output of the `xen-<version>` package
 - Extend the existing Xen bootspec extension to include EFI, Multiboot, version and parameter information
 - Refactors the options pertaining to the dom0 kernel build and configuration to not be EFI-specific.
 - Updates the existing boot builder to use the updated bootspec extension schema when fetching the EFI binary path
 - Make some small tweaks to formatting suggested by the `nixd` language server
 - Extend the Limine install script to detect and build boot entries for the Xen dom0 kernel if the bootspec extension is present for a generation

Configuration changes summary:
 - The `virtualisation.xen.boot` configuration object has been introduced
 - Several non-EFI-specific settings have been moved under `virtualisation.xen.boot` instead of `virtualisation.xen.efi`
 - The `virtualisation.xen.biosBoot` and `virtualisation.xen.efiBoot` objects have been added to the configuration, and multiboot/BIOS-specific and EFI-specific options moved under these keys
 - No Limine configuration options are modified

Bootspec extension changes summary:
 - Added `version` to the bootspec extension to make it easier to generate menus and labels in compatible bootloader modules
 - Renamed `xen` to `efiPath` for the EFI-specific binary in the `boot` output, and updated the boot builder to use this key
 - Added `multibootPath` for the uncompressed multiboot binary within the `boot` output of the package

Limine install script changes summary:
 - Adds a helper function to generate one or more "Xen" entries for booting a Xen hypervisor, using NixOS as dom0
 - Supports both EFI (untested on hardware) and BIOS boot (tested on hardware - Coreboot+SeaBIOS)
 - The Xen helper function is called for each generation and only produces additional multiboot entires if BIOS and/or EFI booting is configured, and the relevant Hypervisor binary is present in the bootspec extension

Packaging (build support) changes for Xen summary:
 - Post-build, decompress the gzip-compressed multiboot binary as not all bootloaders (i.e Limine) support compressed multiboot kernels
 - Add the decompressed multiboot binary to the package outputs as `multiboot`

These changes do not:
- Enable GRUB to be used for booting Xen dom0 kernels. The grub support has been deprecated and we now have Limine as a maintained option for booting BIOS-based systems.
 - Interfere with existing NixOS configurations. Any changed settings in the dom0 module have been configured with `mkRenamedOptionModule` so that users are notified on the change but their existing configuration will still work with the previous EFI-specific configuration options.
 - Remove any existing functionality or configuration options. All renamed options have counterparts in the non-EFI-specific configuration schema proposed in this PR.
 - Modify any Limine module options, or interfere with existing menu generation code. All Xen code is in a separate function called when the Xen bootspec extension is present

Things I have tested:
 - End-to-end build of a BIOS-based Xen dom0 system using this module and the modified Limine install script, running on Coreboot+SeaBIOS, including general Xen functionality on the booted system. No problems were found.

**Limine Install script note!**

This one is mostly only interesting for Limine maintainers.

For some odd reason, I noticed that the first entry in the cmdline and module_string seems to be ignored when using the multiboot module. I've worked around this in the script, but also want to investigate if this is a bug in the script or the limine host binary. It seems from the logs it is being correctly passed, but when booting the first argument seems to be ignored or not received by the relevant multiboot kernel or Linux kernel (which is loaded as the second module, the Xen kernel being the first). I've worked around this by adding a -- as the first argument, as this is a no-op and everything works correctly with this in place.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/393287
base-commit: feaea38332686b0774fc1edcce6e6d0940099dd4
