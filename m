From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ncdns: fix ncdns.goModules derivation, 2022-10-07 -> 2024-05-18
Date: Thu, 01 Aug 2024 14:54:42 +0000
Message-ID: <331542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331542
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

It took an ungodly amount of time but I may have done it:
  
  1. Fix the build error in ncdns.goModules due to a module rename in a
     downstream dependency
  
  2. Add lock files to avoid the same kind of problem that already broke
     the build of ncdns.goModules.
     Note that due to the nature of the x509-compressed module the source
     code dependes on the Go stdlib, so the goModules derivation
     is still not really fully reproducible, but it comes closer.
  
  3. Make ncdns behave more like a normal Go module and use the built-in
     phases of goBuildModule.

  4. Bonus update

Fixes https://github.com/NixOS/nixpkgs/issues/331188

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested via `ncdns.tests`
- [x] Tested compilation of all packages that depend on this change
- [x] Tested basic functionality of all binary files
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/331542
base-commit: 849492e6e2fae04a8add2e2fe692503f96ad1587
