From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,git}.libcxx: add LIBCXXABI_COMPILER_RT flag
Date: Thu, 21 Mar 2024 08:27:21 +0000
Message-ID: <297650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297650
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

fix for aarch64-linux pkgLLVM.libcxx
https://hydra.nixos.org/build/253162977

when building `pkgsLLVM.stdenv` on aarch64-linux the build fails when building libcxxabi due to the undefined symbols
```
                 U __aarch64_ldadd4_acq_rel
                 U __aarch64_ldadd8_acq_rel
                 U __aarch64_swp8_acq_rel
```
setting the cmake flag `LIBCXXABI_COMPILER_RT=ON` adds compiler-rt to the link step. note that for libcxx we already set the flag `LIBCXX_COMPILER_RT=ON`.

https://clang.llvm.org/docs/Toolchain.html#compiler-rt-llvm

change #292043 merged libcxx and libcxxabi builds and thus libcxxabi is now getting compiled with the `-rtlib=compiler-rt` flag. This [flag](https://clang.llvm.org/docs/Toolchain.html#compiler-rt-llvm) uses the clang runtime functions and thus needs to link with the their implementation, which is what `LIBCXXABI_COMPILER_RT=ON` does. when compiled without `-rtlib=compiler-rt` on aarch64 it seems that clang just inlines the implementation so no function call is required. When `compiler-rt` libraries are available the optimizer decides that a function call is preferable to inlining.

testing:
```
for x in {12..17} git; nix-build -A pkgsCross.aarch64-multiplatform.pkgsLLVM.llvmPackages_$x.libcxx
```
llvm14 fails building libunwind, which is a per-existing issue.
llvmgit fails while building compiler-rt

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
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/297650
base-commit: d03ae62edd9402b6ee0471cb1543e1e19585025e
