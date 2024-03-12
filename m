From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dpdk: use `elfutils` instead of abandoned `libelf`
Date: Tue, 12 Mar 2024 00:14:59 +0000
Message-ID: <295168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295168
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Switch from using unmaintained `libelf` to `elfutils` (https://github.com/NixOS/nixpkgs/issues/271473).

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  25 packages marked as broken and skipped:

- linuxKernel.packages.linux_4_19_hardened.dpdk
- linuxKernel.packages.linux_4_19_hardened.dpdk.doc
- linuxKernel.packages.linux_4_19_hardened.dpdk.kmod
- linuxKernel.packages.linux_5_10_hardened.dpdk
- linuxKernel.packages.linux_5_10_hardened.dpdk.doc
- linuxKernel.packages.linux_5_10_hardened.dpdk.kmod
- linuxKernel.packages.linux_5_15_hardened.dpdk
- linuxKernel.packages.linux_5_15_hardened.dpdk.doc
- linuxKernel.packages.linux_5_15_hardened.dpdk.kmod
- linuxKernel.packages.linux_5_4_hardened.dpdk
- linuxKernel.packages.linux_5_4_hardened.dpdk.doc
- linuxKernel.packages.linux_5_4_hardened.dpdk.kmod
- linuxKernel.packages.linux_6_1_hardened.dpdk
- linuxKernel.packages.linux_6_1_hardened.dpdk.doc
- linuxKernel.packages.linux_6_1_hardened.dpdk.kmod
- linuxKernel.packages.linux_6_6_hardened.dpdk
- linuxKernel.packages.linux_6_6_hardened.dpdk.doc
- linuxKernel.packages.linux_6_6_hardened.dpdk.kmod
- linuxKernel.packages.linux_6_7_hardened.dpdk
- linuxKernel.packages.linux_6_7_hardened.dpdk.doc
- linuxKernel.packages.linux_6_7_hardened.dpdk.kmod
- linuxKernel.packages.linux_hardened.dpdk
- linuxKernel.packages.linux_hardened.dpdk.doc
- linuxKernel.packages.linux_hardened.dpdk.kmod
- redpanda-server

  10 packages failed to build: **(I think these are OK.)**

- linuxKernel.packages.linux_4_19.pktgen
- linuxKernel.packages.linux_6_8.dpdk
- linuxKernel.packages.linux_6_8.dpdk.doc
- linuxKernel.packages.linux_6_8.dpdk.kmod
- linuxKernel.packages.linux_latest_libre.dpdk
- linuxKernel.packages.linux_latest_libre.dpdk.doc
- linuxKernel.packages.linux_latest_libre.dpdk.kmod
- linuxKernel.packages.linux_zen.dpdk
- linuxKernel.packages.linux_zen.dpdk.doc
- linuxKernel.packages.linux_zen.dpdk.kmod

  36 packages built:

- dpdk
- dpdk.doc
- linuxKernel.packages.linux_4_19.dpdk
- linuxKernel.packages.linux_4_19.dpdk.doc
- linuxKernel.packages.linux_4_19.dpdk.kmod
- linuxKernel.packages.linux_5_10.dpdk
- linuxKernel.packages.linux_5_10.dpdk.doc
- linuxKernel.packages.linux_5_10.dpdk.kmod
- linuxKernel.packages.linux_5_15.dpdk
- linuxKernel.packages.linux_5_15.dpdk.doc
- linuxKernel.packages.linux_5_15.dpdk.kmod
- linuxKernel.packages.linux_5_4.dpdk
- linuxKernel.packages.linux_5_4.dpdk.doc
- linuxKernel.packages.linux_5_4.dpdk.kmod
- linuxKernel.packages.linux_6_1.dpdk
- linuxKernel.packages.linux_6_1.dpdk.doc
- linuxKernel.packages.linux_6_1.dpdk.kmod
- linuxKernel.packages.linux_6_6.dpdk
- linuxKernel.packages.linux_6_6.dpdk.doc
- linuxKernel.packages.linux_6_6.dpdk.kmod
- linuxKernel.packages.linux_6_7.dpdk
- linuxKernel.packages.linux_6_7.dpdk.doc
- linuxKernel.packages.linux_6_7.dpdk.kmod
- linuxKernel.packages.linux_libre.dpdk
- linuxKernel.packages.linux_libre.dpdk.doc
- linuxKernel.packages.linux_libre.dpdk.kmod
- linuxKernel.packages.linux_lqx.dpdk
- linuxKernel.packages.linux_lqx.dpdk.doc
- linuxKernel.packages.linux_lqx.dpdk.kmod
- linuxKernel.packages.linux_xanmod.dpdk
- linuxKernel.packages.linux_xanmod.dpdk.doc
- linuxKernel.packages.linux_xanmod.dpdk.kmod
- linuxKernel.packages.linux_xanmod_latest.dpdk (linuxKernel.packages.linux_xanmod_stable.dpdk)
- linuxKernel.packages.linux_xanmod_latest.dpdk.doc (linuxKernel.packages.linux_xanmod_stable.dpdk.doc)
- linuxKernel.packages.linux_xanmod_latest.dpdk.kmod (linuxKernel.packages.linux_xanmod_stable.dpdk.kmod)
- spdk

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
GitHub: https://github.com/NixOS/nixpkgs/pull/295168
base-commit: 52544c4a0a84552db4013a8858ade52eaf7ff0ca
