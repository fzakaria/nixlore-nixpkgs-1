From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] RFC: Add gcc offloading to GPUs
Date: Fri, 20 Dec 2024 19:11:27 +0000
Message-ID: <366903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366903
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a dirty attempt to bring the "amdgcn-amdhsa" gcc offloading to nixpkgs. It's quite dirty but I wanted to have some 'working' base so we can translate to the structures that will handle this well. I was following the instructions in https://gcc.gnu.org/wiki/Offloading#Examples

Some of the difficulties are:
* The offload compiler needs to use its self-built newlib, by putting newlib source into gcc source tree. That isn't nicely supported today; newlib is meant as a separate derivation.
* I skipped the $lib output directory in gcc for simplicity.
* The stages do not fit well enough to the two compilers required I think.
* All is quite hardcoded to the single goal I had about gcc+amd.
* I used noSysDirs=false becasue the gcc configure/makefiles build a FLAGS_FOR_TARGET ideal for building newlib, and overriding them from our makeFlags destroys that internal mechanism. I think we should have something like a libc name "newlib-in-gcc", additional to uclibc, etc. that made gcc build newlib all in one.

With this I could build a simple "openmp target" example code in the clang page about Offloading: https://clang.llvm.org/docs/OffloadingDesign.html#offloading-example

@Ericson2314 what is your opinion how can we make these things fit? Ideally we would want AMD/NVIDIA offload in gcc, and AMD/NVIDIA/Intel offload in clang.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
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
GitHub: https://github.com/NixOS/nixpkgs/pull/366903
base-commit: 4323f32e6ce57ea60dcb426e995ed793a288b362
