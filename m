From: "flexiondotorg" <flexiondotorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mwprocapture: fix incorrect hash
Date: Mon, 22 Apr 2024 12:34:32 +0000
Message-ID: <305990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305990
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

The mwprocapture 1.3.0.4390 driver has been republished by Magewell without a version change. Tested with Linux 6.6 and 6.8 using Pro Capture Dual HDMI (11080).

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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  19 packages built:

- linuxKernel.packages.linux_4_19.mwprocapture
- linuxKernel.packages.linux_4_19_hardened.mwprocapture
- linuxKernel.packages.linux_5_10.mwprocapture
- linuxKernel.packages.linux_5_10_hardened.mwprocapture
- linuxKernel.packages.linux_5_15.mwprocapture
- linuxKernel.packages.linux_5_15_hardened.mwprocapture
- linuxKernel.packages.linux_5_4.mwprocapture
- linuxKernel.packages.linux_5_4_hardened.mwprocapture
- linuxKernel.packages.linux_6_1.mwprocapture
- linuxKernel.packages.linux_6_1_hardened.mwprocapture
- linuxKernel.packages.linux_6_6.mwprocapture
- linuxKernel.packages.linux_hardened.mwprocapture (linuxKernel.packages.linux_6_6_hardened.mwprocapture)
- linuxKernel.packages.linux_6_8.mwprocapture
- linuxKernel.packages.linux_latest_libre.mwprocapture
- linuxKernel.packages.linux_libre.mwprocapture
- linuxKernel.packages.linux_lqx.mwprocapture
- linuxKernel.packages.linux_xanmod.mwprocapture
- linuxKernel.packages.linux_xanmod_latest.mwprocapture (linuxKernel.packages.linux_xanmod_stable.mwprocapture)
- linuxKernel.packages.linux_zen.mwprocapture

---
GitHub: https://github.com/NixOS/nixpkgs/pull/305990
base-commit: bd509c2feca5f063e5f4f16510def335aaa165e1
