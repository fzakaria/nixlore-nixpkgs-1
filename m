From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Linux Kernel Toolchain Selection Fixes
Date: Mon, 17 Mar 2025 10:34:49 +0000
Message-ID: <390631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390631
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is another approach to hopefully finally defeat the compiler/toolchain selection bugs in our Linux kernel derivations. See #389485 for a previous approach at fixing this.

 I added basic tests that check whether the right compiler is picked up and whether the configfile and kernel build deriviations agree on the toolchain.

To make clang/LLVM toolchains working again, I switched back to explicitly configuring the right tools to use.

**Help is very welcome!**

From my perspective, the following attributes must work before we can merge this:
```nix
let
  pkgs = import /path/to/nixpkgs {};
  pkgsLLVM = pkgs.pkgsLLVM;
  pkgsAarch64 = pkgs.pkgsCross.aarch64-multiplatform;
in {
  # Vanilla
  linux_latest = pkgs.linux_latest;

  # Vanilla cross
  cross_linux_latest = pkgsAarch64.linux_latest;

  # Vanilla/Clang
  clang_stdenv_linux_latest = pkgs.linux_latest.override {
    # This is the same as clangStdenv.
    stdenv = pkgs.llvmPackages.stdenv;
  };

  # Vanilla/Clang/lld
  llvm_stdenv_linux_latest = let
    stdenv = pkgs.overrideCC pkgs.llvmPackages.stdenv (
      pkgs.llvmPackages.stdenv.cc.override {
        bintools = pkgs.llvmPackages.bintools;
      }
    );
  in pkgs.linux_latest.override {
    inherit stdenv;
  };

  # Full LLVM toolchain
  llvm_linux_latest = pkgsLLVM.linux_latest;
}
```
## Status Overview

- [x] Vanilla GCC: Works :green_heart:
- [x] Vanilla cross: Works :green_heart:
- [x] Vanilla/Clang: Works, but without Rust :yellow_heart:
- [x] Vanilla/Clang/lld: Works, but without Rust :yellow_heart:
- [x] Full LLVM toolchain: Works, but without Rust :yellow_heart:
- [ ] Repair Rust support :crab:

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
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/390631
base-commit: 7233f933c9d90e4ecdf4d1b3bd690248dd779038
