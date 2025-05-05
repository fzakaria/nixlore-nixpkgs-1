From: "flexiondotorg" <flexiondotorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.mwprocapture: 1.3.0.4390 -> 1.3.4418
Date: Mon, 05 May 2025 14:58:23 +0000
Message-ID: <404390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404390
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version V1.3.0.4390 of mwprocapture (the Linux driver for the Magewell Pro Capture family) FTBFS when building against Linux 6.12 and newer.

Magewell offers a revised driver. *Note the version numbering has changed in this release*. This pull request updates the driver version to 1.3.4418, which is compatible with past kernel releases and Linux 6.12 to 6.14.

Vendor change log:
- Fix the compatibility issue of the kernel driver for RHEL9.4.
- Add the preset function for contrast/brightness/saturation/hue values.
- Support the installation of drivers in a Secure Boot environment.

## Marked broken for Linux 6.15 and newer

**However, since I first submitted this pull request, Linux 6.15 has been released, and the mwprocapture does not build against Linux 6.15 and newer. I have marked the mwprocapture driver as broken on Linux 6.15 and newer while I chase a fix with Magewell.**

Tested using a Magewell Pro Capture Dual HDMI (11080) and Magewell Pro Capture Quad HDMI (11100) on NixOS 24.11 and 25.05 using Linux 6.12. This fixes #403297

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `df63fc5655c4a9de81b5e3b0d6d78d85e6076a33`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.mwprocapture
- linuxKernel.packages.linux_6_15.mwprocapture
- linuxKernel.packages.linux_latest_libre.mwprocapture

  :white_check_mark: 21 packages built:

- linuxKernel.packages.linux_5_10.mwprocapture
- linuxKernel.packages.linux_5_10_hardened.mwprocapture
- linuxKernel.packages.linux_5_15.mwprocapture
- linuxKernel.packages.linux_5_15_hardened.mwprocapture
- linuxKernel.packages.linux_5_4.mwprocapture
- linuxKernel.packages.linux_6_1.mwprocapture
- linuxKernel.packages.linux_6_12.mwprocapture
- linuxKernel.packages.linux_hardened.mwprocapture (linuxKernel.packages.linux_6_12_hardened.mwprocapture)
- linuxKernel.packages.linux_6_13.mwprocapture
- linuxKernel.packages.linux_6_13_hardened.mwprocapture
- linuxKernel.packages.linux_6_14.mwprocapture
- linuxKernel.packages.linux_6_14_hardened.mwprocapture
- linuxKernel.packages.linux_6_1_hardened.mwprocapture
- linuxKernel.packages.linux_6_6.mwprocapture
- linuxKernel.packages.linux_6_6_hardened.mwprocapture
- linuxKernel.packages.linux_ham.mwprocapture
- linuxKernel.packages.linux_libre.mwprocapture
- linuxKernel.packages.linux_lqx.mwprocapture
- linuxKernel.packages.linux_xanmod.mwprocapture
- linuxKernel.packages.linux_xanmod_latest.mwprocapture (linuxKernel.packages.linux_xanmod_stable.mwprocapture)
- linuxKernel.packages.linux_zen.mwprocapture

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/404390
base-commit: 1028002a944604767c32f879ec131605f08e83b0
