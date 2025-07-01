From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/libvirtd: Make all OVMF images from QEMU package available
Date: Tue, 01 Jul 2025 16:18:42 +0000
Message-ID: <421549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421549
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR primarily addresses the broken libvirtd QEMU VMs after configuration switches.
Domains, essentially VMs in libvirt parlance, have `loader` and `nvram` defined for their firmware. Loader being the firmware image, and NVRAM being the variable values, accompanied with an NVRAM template. The image and template entries in the configuration point to the canonical paths in QEMU package. Once the hash for QEMU package used by the module changes, the domains cannot be edited anymore without manually changing these canonical paths to point to the current QEMU package path. Eventually when the old path gets garbage collected, domains break.

A prior remedy to firmware image and variable template stability was landed in 84a6a3683b7e10122d7a2c00a150cc1b1c02c4bb (albeit without a commit message) in 2017, relying on now obsolete `nvram` option in `qemu.conf`. This option was [removed from libvirt in 2019](https://github.com/libvirt/libvirt/commit/75597f022a69bc8000ddcdea857b77fe45f0d874) and was being ignored since then, with an warning logged.
```
% journalctl -u libvirtd -p warning -g nvram -o cat | uniq
Obsolete nvram variable is set while firmware metadata files found. Note that the nvram config file variable is going to be ignored.
```
Since [Apr 2019](https://github.com/qemu/qemu/commit/536d2173b2b35fef6be0d4fa2645bf812ef8ba3d), QEMU has been shipping with EDK II ROMs; along with a then-new way of mapping these images to machine types with [descriptor JSON files](https://github.com/qemu/qemu/commit/13814db0408a87ab198e5c4e742def1c56662df7). QEMU looks up for these descriptors under `/var/lib/firmware/qemu`. These descriptors are the reason `nvram` configurable was retired in libvirt.  In the module we create a package of these descriptor files but replaceInPlace image and template paths to point the symlinks under /run/libvirt/nix-ovmf.

Given now the module always have access to OVMF images and templates for i386 (+secure boot), x86_64 (+secure boot), arm, aarch64, loongarch64, and riscv64 architectures; it removes the the `virtualisation.libvirtd.qemu.ovmf` submodule entirely. To the best of my understanding pkgs.OVMF doesn't offer that isn't already shipped with QEMU, and given QEMU package by default brings these blobs, there's also a no storage saving optimization.

### TODO:
- [x] Add an entry to NixOS 25.11 Release Notes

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
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/421549
base-commit: 00d5a2d2b3bef071107ce6a4dbc2ea548a2ddbf4
