From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] rocmPackages: use compressed device binaries to save space
Date: Mon, 22 Apr 2024 06:14:03 +0000
Message-ID: <305920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305920
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **rocmPackages: backport compressed device binaries**
- **rocmPackages: enable comgr support for compressed device binaries**
- **rocmPackages: enable clr support for compressed device binaries**
- **rocmPackages: build composable_kernel with compressed device binaries**

## Things needs to be done

- [ ] Fix LLVM tests
- [ ] Fix Clang tests

## Description of changes

`composable_kernel` has become so large that it has exceeded Hydra's cache limit (#299589) due to the large number of GPU code (device binaries). Fortunately, LLVM has recently introduced _compressed_ deivce binaries that can (theoretically) substantially decrease the size occupied by device binaries. This PR backports the relevant LLVM commits and implemented necessary support for compressed device binaries in the ROCm runtime.

- Manual backport of https://github.com/llvm/llvm-project/commit/7e2823438e920d25364ff92b62ad90020c31bb59 and https://github.com/llvm/llvm-project/commit/78dca4af5a9fd77972f80e9f1ff33a00b95f669e.
- Added support for compressed device binaries in comgr and clr runtime for compressed device binaries to be actually usable. I'm currently in the process of upstreaming the changes (ROCm/llvm-project#65 and ROCm/clr#75)

A temporary fix for clr's CMake files is contained as well for easier testing. This will be removed before the final review.

`composable_kernel` is still building for me (78% at the time of writing). I've built `composable_kernel` for my GPU architecture and all test suites have passed, but I still need to build against all architectures to verify the space saving. Will report back how much space `composable_kernel` now occupies once it finishes.

Update: only 1.3G now!
```
> du -hs /nix/store/67k19v0i883bx5jqizrwvv9n4gyjblcr-composable_kernel-6.0.2
1.3G	/nix/store/67k19v0i883bx5jqizrwvv9n4gyjblcr-composable_kernel-6.0.2
```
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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/305920
base-commit: c41d42c6ca30970aff351e04d9415c9d7919f4c8
