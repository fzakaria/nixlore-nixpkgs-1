From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] lib.systems: raise minimum loongarch64 feature support
Date: Thu, 01 May 2025 02:27:10 +0000
Message-ID: <403201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403201
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(folks, please don't cherry-pick this)
```
nix-repl> pkgsCross.loongarch64-linux.stdenv.hostPlatform.gcc  
{
  arch = "la64v1.0";
  strict-align = false;
}

nix-repl> pkgsCross.loongarch64_nosimd-linux.stdenv.hostPlatform.gcc
{
  arch = "loongarch64";
  strict-align = true;
}

nix-repl> (lib.systems.elaborate "loongarch64-linux").gcc
{
  arch = "la64v1.0";
  strict-align = false;
}
```
The situation is all loongarch64 desktop and server CPUs support la64v1.0, mainly lsx 128-bit vector instruction set; however, there are still cheap SBCs with 2K0300 on the market, and they don't support lsx. Given their cost-effectiveness and widespread adoption in various college competitions, they may not be out of the market for the time being. Considering that the performance of 2K0300 is approximately equivalent to 0.6 times of one cortex A53, most of these SBCs are only equipped with 512MB of memory, and are mainly used as embedded comtrollers, they are less likely to benefit from native compilation,

The current plan is that our native bootstrap tarball and cache (in preparation!) are only for users of la64v1.0, and users of loongarch64 baseline (if any) should use `pkgsCross.loongarch64_nosimd-linux` to build the software and systems.

Loongson community has not obtained a formal name for this special kind of CPU yet, so we follow the "loongarch64-nosimd" name coming from AOSC OS.

See https://github.com/loongson/la-softdev-convention/blob/master/la-softdev-convention.adoc#10-operating-system-package-build-requirements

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
GitHub: https://github.com/NixOS/nixpkgs/pull/403201
base-commit: 583eef75e722741878b186f5bdf5a826d638f868
