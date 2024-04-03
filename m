From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ndiswrapper: use `elfutils` instead of abandoned `libelf`
Date: Wed, 03 Apr 2024 16:47:45 +0000
Message-ID: <301292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301292
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Switch from using unmaintained `libelf` to `elfutils` (https://github.com/NixOS/nixpkgs/issues/271473).

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  19 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_10.ndiswrapper
- linuxKernel.packages.linux_5_10_hardened.ndiswrapper
- linuxKernel.packages.linux_5_15.ndiswrapper
- linuxKernel.packages.linux_5_15_hardened.ndiswrapper
- linuxKernel.packages.linux_6_1.ndiswrapper
- linuxKernel.packages.linux_6_1_hardened.ndiswrapper
- linuxKernel.packages.linux_6_6.ndiswrapper
- linuxKernel.packages.linux_6_6_hardened.ndiswrapper
- linuxKernel.packages.linux_6_7.ndiswrapper
- linuxKernel.packages.linux_6_7_hardened.ndiswrapper
- linuxKernel.packages.linux_6_8.ndiswrapper
- linuxKernel.packages.linux_hardened.ndiswrapper
- linuxKernel.packages.linux_latest_libre.ndiswrapper
- linuxKernel.packages.linux_libre.ndiswrapper
- linuxKernel.packages.linux_lqx.ndiswrapper
- linuxKernel.packages.linux_xanmod.ndiswrapper
- linuxKernel.packages.linux_xanmod_latest.ndiswrapper
- linuxKernel.packages.linux_xanmod_stable.ndiswrapper
- linuxKernel.packages.linux_zen.ndiswrapper

  2 packages failed to build:

- linuxKernel.packages.linux_4_19_hardened.ndiswrapper
- linuxKernel.packages.linux_5_4_hardened.ndiswrapper

  2 packages built:

- linuxKernel.packages.linux_4_19.ndiswrapper
- linuxKernel.packages.linux_5_4.ndiswrapper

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
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/301292
base-commit: 75a18a64ed1f53647a429142d18ce54c8432cfa3
