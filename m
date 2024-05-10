From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Update realtek drivers rtl8189es, rtl8189fs, rtl8192eu, rtl8723ds, rtl8812au, rtl8821cu
Date: Fri, 10 May 2024 16:30:12 +0000
Message-ID: <310633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310633
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Fixes builds as part of ZHF #309482. Remaining failures are transitive because linux-config fails to build (see nixpkgs-review at the end).

I have access to a card with a Realtek 8812AU chipset, so I tested that driver on actual hardware with linuxPackages_latest. For the others I can only say that the build no longer fails.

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
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- linuxKernel.packages.linux_lqx.rtl8189es
- linuxKernel.packages.linux_lqx.rtl8189fs
- linuxKernel.packages.linux_lqx.rtl8192eu
- linuxKernel.packages.linux_lqx.rtl8723ds
- linuxKernel.packages.linux_lqx.rtl8812au
- linuxKernel.packages.linux_lqx.rtl8821cu

  108 packages built:

- linuxKernel.packages.linux_4_19.rtl8189es
- linuxKernel.packages.linux_4_19.rtl8189fs
- linuxKernel.packages.linux_4_19.rtl8192eu
- linuxKernel.packages.linux_4_19.rtl8723ds
- linuxKernel.packages.linux_4_19.rtl8812au
- linuxKernel.packages.linux_4_19.rtl8821cu
- linuxKernel.packages.linux_4_19_hardened.rtl8189es
- linuxKernel.packages.linux_4_19_hardened.rtl8189fs
- linuxKernel.packages.linux_4_19_hardened.rtl8192eu
- linuxKernel.packages.linux_4_19_hardened.rtl8723ds
- linuxKernel.packages.linux_4_19_hardened.rtl8812au
- linuxKernel.packages.linux_4_19_hardened.rtl8821cu
- linuxKernel.packages.linux_5_10.rtl8189es
- linuxKernel.packages.linux_5_10.rtl8189fs
- linuxKernel.packages.linux_5_10.rtl8192eu
- linuxKernel.packages.linux_5_10.rtl8723ds
- linuxKernel.packages.linux_5_10.rtl8812au
- linuxKernel.packages.linux_5_10.rtl8821cu
- linuxKernel.packages.linux_5_10_hardened.rtl8189es
- linuxKernel.packages.linux_5_10_hardened.rtl8189fs
- linuxKernel.packages.linux_5_10_hardened.rtl8192eu
- linuxKernel.packages.linux_5_10_hardened.rtl8723ds
- linuxKernel.packages.linux_5_10_hardened.rtl8812au
- linuxKernel.packages.linux_5_10_hardened.rtl8821cu
- linuxKernel.packages.linux_5_15.rtl8189es
- linuxKernel.packages.linux_5_15.rtl8189fs
- linuxKernel.packages.linux_5_15.rtl8192eu
- linuxKernel.packages.linux_5_15.rtl8723ds
- linuxKernel.packages.linux_5_15.rtl8812au
- linuxKernel.packages.linux_5_15.rtl8821cu
- linuxKernel.packages.linux_5_15_hardened.rtl8189es
- linuxKernel.packages.linux_5_15_hardened.rtl8189fs
- linuxKernel.packages.linux_5_15_hardened.rtl8192eu
- linuxKernel.packages.linux_5_15_hardened.rtl8723ds
- linuxKernel.packages.linux_5_15_hardened.rtl8812au
- linuxKernel.packages.linux_5_15_hardened.rtl8821cu
- linuxKernel.packages.linux_5_4.rtl8189es
- linuxKernel.packages.linux_5_4.rtl8189fs
- linuxKernel.packages.linux_5_4.rtl8192eu
- linuxKernel.packages.linux_5_4.rtl8723ds
- linuxKernel.packages.linux_5_4.rtl8812au
- linuxKernel.packages.linux_5_4.rtl8821cu
- linuxKernel.packages.linux_5_4_hardened.rtl8189es
- linuxKernel.packages.linux_5_4_hardened.rtl8189fs
- linuxKernel.packages.linux_5_4_hardened.rtl8192eu
- linuxKernel.packages.linux_5_4_hardened.rtl8723ds
- linuxKernel.packages.linux_5_4_hardened.rtl8812au
- linuxKernel.packages.linux_5_4_hardened.rtl8821cu
- linuxKernel.packages.linux_6_1.rtl8189es
- linuxKernel.packages.linux_6_1.rtl8189fs
- linuxKernel.packages.linux_6_1.rtl8192eu
- linuxKernel.packages.linux_6_1.rtl8723ds
- linuxKernel.packages.linux_6_1.rtl8812au
- linuxKernel.packages.linux_6_1.rtl8821cu
- linuxKernel.packages.linux_6_1_hardened.rtl8189es
- linuxKernel.packages.linux_6_1_hardened.rtl8189fs
- linuxKernel.packages.linux_6_1_hardened.rtl8192eu
- linuxKernel.packages.linux_6_1_hardened.rtl8723ds
- linuxKernel.packages.linux_6_1_hardened.rtl8812au
- linuxKernel.packages.linux_6_1_hardened.rtl8821cu
- linuxKernel.packages.linux_6_6.rtl8189es
- linuxKernel.packages.linux_6_6.rtl8189fs
- linuxKernel.packages.linux_6_6.rtl8192eu
- linuxKernel.packages.linux_6_6.rtl8723ds
- linuxKernel.packages.linux_6_6.rtl8812au
- linuxKernel.packages.linux_6_6.rtl8821cu
- linuxKernel.packages.linux_hardened.rtl8189es (linuxKernel.packages.linux_6_6_hardened.rtl8189es)
- linuxKernel.packages.linux_hardened.rtl8189fs (linuxKernel.packages.linux_6_6_hardened.rtl8189fs)
- linuxKernel.packages.linux_hardened.rtl8192eu (linuxKernel.packages.linux_6_6_hardened.rtl8192eu)
- linuxKernel.packages.linux_hardened.rtl8723ds (linuxKernel.packages.linux_6_6_hardened.rtl8723ds)
- linuxKernel.packages.linux_hardened.rtl8812au (linuxKernel.packages.linux_6_6_hardened.rtl8812au)
- linuxKernel.packages.linux_hardened.rtl8821cu (linuxKernel.packages.linux_6_6_hardened.rtl8821cu)
- linuxKernel.packages.linux_6_8.rtl8189es
- linuxKernel.packages.linux_6_8.rtl8189fs
- linuxKernel.packages.linux_6_8.rtl8192eu
- linuxKernel.packages.linux_6_8.rtl8723ds
- linuxKernel.packages.linux_6_8.rtl8812au
- linuxKernel.packages.linux_6_8.rtl8821cu
- linuxKernel.packages.linux_latest_libre.rtl8189es
- linuxKernel.packages.linux_latest_libre.rtl8189fs
- linuxKernel.packages.linux_latest_libre.rtl8192eu
- linuxKernel.packages.linux_latest_libre.rtl8723ds
- linuxKernel.packages.linux_latest_libre.rtl8812au
- linuxKernel.packages.linux_latest_libre.rtl8821cu
- linuxKernel.packages.linux_libre.rtl8189es
- linuxKernel.packages.linux_libre.rtl8189fs
- linuxKernel.packages.linux_libre.rtl8192eu
- linuxKernel.packages.linux_libre.rtl8723ds
- linuxKernel.packages.linux_libre.rtl8812au
- linuxKernel.packages.linux_libre.rtl8821cu
- linuxKernel.packages.linux_xanmod.rtl8189es
- linuxKernel.packages.linux_xanmod.rtl8189fs
- linuxKernel.packages.linux_xanmod.rtl8192eu
- linuxKernel.packages.linux_xanmod.rtl8723ds
- linuxKernel.packages.linux_xanmod.rtl8812au
- linuxKernel.packages.linux_xanmod.rtl8821cu
- linuxKernel.packages.linux_xanmod_latest.rtl8189es (linuxKernel.packages.linux_xanmod_stable.rtl8189es)
- linuxKernel.packages.linux_xanmod_latest.rtl8189fs (linuxKernel.packages.linux_xanmod_stable.rtl8189fs)
- linuxKernel.packages.linux_xanmod_latest.rtl8192eu (linuxKernel.packages.linux_xanmod_stable.rtl8192eu)
- linuxKernel.packages.linux_xanmod_latest.rtl8723ds (linuxKernel.packages.linux_xanmod_stable.rtl8723ds)
- linuxKernel.packages.linux_xanmod_latest.rtl8812au (linuxKernel.packages.linux_xanmod_stable.rtl8812au)
- linuxKernel.packages.linux_xanmod_latest.rtl8821cu (linuxKernel.packages.linux_xanmod_stable.rtl8821cu)
- linuxKernel.packages.linux_zen.rtl8189es
- linuxKernel.packages.linux_zen.rtl8189fs
- linuxKernel.packages.linux_zen.rtl8192eu
- linuxKernel.packages.linux_zen.rtl8723ds
- linuxKernel.packages.linux_zen.rtl8812au
- linuxKernel.packages.linux_zen.rtl8821cu

---
GitHub: https://github.com/NixOS/nixpkgs/pull/310633
base-commit: 6c8398505cfbbc3c08ef37ff3d399c0d44b89588
