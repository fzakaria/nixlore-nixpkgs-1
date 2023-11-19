From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python311Packages.scikit-misc: fix build openblas64 pkg-config failure
Date: Sun, 19 Nov 2023 07:26:18 +0000
Message-ID: <268456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268456
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openblas v0.3.22 renamed openblas.pc -> openblas64.pc. this change adds a patch that adds openblas64 to the list of names to check. patch submitted upstream https://github.com/has2k1/scikit-misc/pull/29

ZHF: #265948
https://hydra.nixos.org/build/241192431

failures appear to be due to the plotnine module failing, lots of attribute errors due to one of its dependencies changing.

Result of `nixpkgs-review pr 268456` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python310Packages.rlax
- python310Packages.rlax.dist
- python311Packages.rlax
- python311Packages.rlax.dist

  8 packages failed to build:

- python310Packages.bsuite
- python310Packages.bsuite.dist
- python310Packages.plotnine
- python310Packages.plotnine.dist
- python311Packages.bsuite
- python311Packages.bsuite.dist
- python311Packages.plotnine
- python311Packages.plotnine.dist

  4 packages built:

- python310Packages.scikit-misc
- python310Packages.scikit-misc.dist
- python311Packages.scikit-misc
- python311Packages.scikit-misc.dist

## Description of changes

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/268456
base-commit: e8e29778437cc426514b7f664a2535201c64a316
