From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dupe-krill: remove Cargo.lock, fix hashes
Date: Mon, 16 Sep 2024 16:48:23 +0000
Message-ID: <342348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342348
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- upstream added Cargo.lock in 1.4.9, use it instead of keeping one in nixpkgs:
https://github.com/kornelski/dupe-krill/commit/ad3430c076212a62f614fefb6562412c045fb0dd
- fix hashes

## Description of changes

Fixes build of `dupe-krill` (fails since `2024-06-20`):
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.dupe-krill.x86_64-linux
https://hydra.nixos.org/build/263595364
```text
dupe-krill-1.4.9-vendor.tar.gz> Running phase: installPhase
dupe-krill-1.4.9-vendor.tar.gz> Running phase: fixupPhase
dupe-krill-1.4.9-vendor.tar.gz> shrinking RPATHs of ELF executables and libraries in /nix/store/lvwp25l73h61rsnc5ilkggls2pvcs7ic-dupe-krill-1.4.9-vendor.tar.gz
dupe-krill-1.4.9-vendor.tar.gz> checking for references to /build/ in /nix/store/lvwp25l73h61rsnc5ilkggls2pvcs7ic-dupe-krill-1.4.9-vendor.tar.gz...
dupe-krill-1.4.9-vendor.tar.gz> patching script interpreter paths in /nix/store/lvwp25l73h61rsnc5ilkggls2pvcs7ic-dupe-krill-1.4.9-vendor.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/hdmddyzq9zczdccwib9zx5walz9rkbir-dupe-krill-1.4.9-vendor.tar.gz.drv':
        likely URL: (unknown)
         specified: sha256-jEMvvFOcFij4lT/5Y5xARaVURT/evV9u1Vkqtm4al+g=
            got:    sha256-PEGBHeUs4VG5sx087AeqVp8sFh3Z2N9PSqF12ITADL8=
error: 1 dependencies of derivation '/nix/store/3sm1jwqvbrwpkv6z7qz12sx8x0a0inrv-dupe-krill-1.4.9.drv' failed to build
```
On hydra logs do not show it, but it fails with hash mismatch after update to `1.4.9` (#320977)
I assume `r-ryantm` could not handle hashes with `postFetch` that package had inside.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/342348
base-commit: ebccf546c91b3b4564b731459750cd31e08d7551
