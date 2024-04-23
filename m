From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/71] cuda-modules: fixed output derivations and new modules
Date: Tue, 23 Apr 2024 03:54:12 +0000
Message-ID: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- Updated cuDNN and a host of other packages thanks to updates to the python scripts.
  - Closes #270446.
  - Closes #296185.
  - Closes #296340.
- Redistributables use fixed output derivations.
  - Closes #281175.
- Heavier use of modules to provide better error messages and type-checking of raw JSON data being turned into derivations.
- Use of [`lib.filesystem.packagesFromDirectoryRecursive`](https://noogle.dev/f/lib/filesystem/packagesFromDirectoryRecursive) to simplify packaging of loose packages.
- Includes the changes proposed in #291471.
- Removed use of symlink farms in creating "fat" output `out`; now using `nix-support/propagated-build-inputs`.
  - Closes #271792.
  - *Should* close #293320 -- must verify!
- CUDA redistributables are now marked as being on an unsupported platform when `cudaSupport = false`.
- Moved scripts from https://github.com/ConnorBaker/cuda-redist-find-features/tree/feat/recursive-nar-hash-for-FOD in-tree!

### TODO

- CUDA 12.5's run file installer, GDB, and NVCC need revisions to their overrides because they no longer build due to missing libraries or invalid patches.
- The deeply nested JSON is meant mostly to minimize the amount of JSON being vendored in Nixpkgs. It does complicate things on my end though -- what would the the design look like without trying to minimize it?
- Clean (and simplify?) the modules
- Fix build errors in-tree
- Test eval on `aarch64-linux` and `*-darwin`
- Documentation
- Check whether #279872 is resolved with the changes to `setupCudaHook`

Files with references to CUDA that I need to fix up or create separate issues for:

#### Docs

- [ ] ./doc/languages-frameworks/cuda.section.md
- [ ] Everything in ./pkgs/development/cuda-modules

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/306172
base-commit: 2c89157da4f246422ed34f72e34add6ba560c916
