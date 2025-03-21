From: "picostove" <picostove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] flang,flang-rt: init for LLVM 21+
Date: Fri, 21 Mar 2025 20:33:26 +0000
Message-ID: <391942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391942
X-GitHub-Login: picostove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `flang` and `flang-rt` for LLVM 21+. While `flang{,-new}` is available in older versions of LLVM, this is the first release that splits out the `flang-rt` runtime build, which IMO makes it slot nicely into the nixpkgs cross build logic.

- This PR targets staging because of the cc-wrapper changes (really, just the `-fc1` bit), but happy to split this out if it's easier to land separately
- I use overrideCC to force clang for the flang build since g++ was reliably OOMing my machine. There's a cmake flag for helping this now [`FLANG_PARALLEL_COMPILE_JOBS`](https://github.com/llvm/llvm-project/blob/6b00ae6359b6442b827d0961357a09ec8dce72a4/flang/CMakeLists.txt#L470), but then it seems a bit funky - maybe use `$NIX_BUILD_CORES / 2`?
- I haven't tried openmp at all
- Depends on PR #390756 for fixing MLIR
- I haven't added myself as a maintainer, but happy to do so!

What I've tested:
- `x86_64-linux` native
- `aarch64-linux` native
- `x86_64-linux` cross to `riscv64-linux`
- `aarch64-linux` cross to `riscv64-linux`

Closes issue #361133

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/391942
base-commit: 8ad49a1dc2bdfce8d84fab41144e08163d7b319b
