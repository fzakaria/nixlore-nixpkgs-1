From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] edk2: 202402 -> 202408
Date: Tue, 23 Jul 2024 05:46:26 +0000
Message-ID: <329338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329338
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

edk2:
+ remove obsoleted patch
+ ensure patches to EDK II and OpenSSL are propagated to edk2.mkDerivation
+ update to 202405 with patch to avoid stuck system (#325403)
+ update to 202408

edk2-uefi-shell:
+ mark as broken on Darwin aarch64

OVMF:
+ fix build on Darwin x86-64
+ update Debian source used for building NVRAM variable templates with MSFT keys
+ expose NVRAM variable templates through passthru

## Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  47 packages built:

- OVMF
- OVMF-cloud-hypervisor
- OVMF-cloud-hypervisor.fd
- OVMF.fd
- OVMFFull
- OVMFFull.fd
- edk2
- edk2-uefi-shell
- lxd-lts
- multipass
- qemu_xen (qemu_xen_4_19)
- qemu_xen.debug (qemu_xen_4_19.debug)
- qemu_xen.ga (qemu_xen_4_19.ga)
- qemu_xen_4_16
- qemu_xen_4_16.debug
- qemu_xen_4_16.ga
- qemu_xen_4_17
- qemu_xen_4_17.debug
- qemu_xen_4_17.ga
- qemu_xen_4_18
- qemu_xen_4_18.debug
- qemu_xen_4_18.ga
- quickemu
- quickgui
- quickgui.debug
- quickgui.pubcache
- xen-guest-agent
- xen-slim
- xen-slim.boot
- xen-slim.dev
- xen-slim.doc
- xen-slim.man
- xenPackages.xen_4_16-slim
- xenPackages.xen_4_16-slim.boot
- xenPackages.xen_4_16-slim.dev
- xenPackages.xen_4_16-slim.doc
- xenPackages.xen_4_16-slim.man
- xenPackages.xen_4_17-slim
- xenPackages.xen_4_17-slim.boot
- xenPackages.xen_4_17-slim.dev
- xenPackages.xen_4_17-slim.doc
- xenPackages.xen_4_17-slim.man
- xenPackages.xen_4_18-slim
- xenPackages.xen_4_18-slim.boot
- xenPackages.xen_4_18-slim.dev
- xenPackages.xen_4_18-slim.doc
- xenPackages.xen_4_18-slim.man

## Result of `nixpkgs-review` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built:

- OVMF
- OVMF-cloud-hypervisor
- OVMF-cloud-hypervisor.fd
- OVMF.fd
- OVMFFull
- OVMFFull.fd
- edk2
- edk2-uefi-shell
- quickemu

## Result of `nixpkgs-review` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- OVMF
- OVMF.fd
- OVMFFull
- OVMFFull.fd
- edk2-uefi-shell
- quickemu

  1 package built:

- edk2

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/329338
base-commit: 6a05230a6a66b0eeef980a0181d710eea4365877
