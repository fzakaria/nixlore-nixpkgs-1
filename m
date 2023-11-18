From: "DGollings" <DGollings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python-doctr[torch]: init at 0.7.0
Date: Sat, 18 Nov 2023 11:57:21 +0000
Message-ID: <268285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268285
X-GitHub-Login: DGollings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
Adds python-doctr with pyTorch support to nixpkgs.

This is automatically converted (using a well known gpt) version of a flake I made for personal use which works: https://github.com/DGollings/nix-doctr

As it took significant effort to package it it felt like a waste to keep it to myself, but I am quite aware this is unlikely to be up to nixpkgs standard. Guidance is requested as to how to tackle this

Significant effort in that its one of those typical C packages that pretends to be Python, with lots of binaries and dependencies

There are five new to nixpkgs python packages within, `mplcursors`, `ctypesgen`, `pypdfium2` and `python-doctr[pytorch]`

`mplcursors` and `pypdfium2` could be separate packages, `ctypesgen` is a fork by the pypdfium2 team so I'd suggest keeping that embedded in `pypdfium2`

`python-doctr` is quite useless without `python-doctr-pytorch` (and `python-doctr-tensorflow` has not been packaged yet) so they should likely either supersede `python-doctr` or `python-doctr` needs some kind of config option

## Things done

- Built on platform(s)
  - [X] x86_64-linux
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
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/268285
base-commit: b9aa1e958b732626062f78fd0a0dd60ae42d84a6
