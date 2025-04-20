From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] cc-wrapper: add support for `strictflexarrays1` & `strictflexarrays3` hardening flags
Date: Sun, 20 Apr 2025 22:25:06 +0000
Message-ID: <400408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400408
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More background on these flags: https://best.openssf.org/Compiler-Hardening-Guides/Compiler-Options-Hardening-Guide-for-C-and-C++.html#enable-strict-flexible-arrays

In short, they improve coverage of fortify checks by reducing the number of cases the compiler has to be permissive with.

Initially I was just going to add `strictflexarrays3` and be satisfied with leaving it as a `pkgsExtraHardening` flag until projects had caught up and stopped using old-fashioned flexible array declarations, but as you can see from the number of `strictflexarrays3` disablements I've added, there are quite a lot of projects with this problem (and this is only the tip of the iceberg - cpython heavily uses `[1]`-style declarations in its API, meaning much of the python ecosystem will fail to compile with `strictflexarrays3` - see https://github.com/python/cpython/issues/84301). So I've also added `strictflexarrays1`which is the strictest mode python will compile with, and used _that_ for `pkgsExtraHardening`. `strictflexarrays3` is left for those who want to experiment and/or don't need many python packages.

The behaviour of the two flags exactly mirrors the behaviours of `fortify` and `fortify3` and in fact is largely implemented through a copy-pasta of most of those code fragments. A number of `tests.hardeningFlags` tests are added to prove this. As ever, tinkering with the hardening flags tests caused me to do a bit of refactoring.

As ever, neither of these new flags are enabled by default for normal packagesets.

Tested build of many packages with `strictflexarrays3` default-enabled on aarch64-linux and macos 12 x86_64 (enough to gather the various fixes included in this PR). Successfully bootstapped `pkgsMusl`, `pkgsStatic`, `pkgsCross.riscv64` on aarch64-linux.

Tested `tests.hardeningFlags` on the default packageset for aarch64-linux and macos 12 x86_64, `pkgsLLVM`, `pkgsi686Linux`, `pkgsMusl`, `pkgsStatic` with expected results.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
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
GitHub: https://github.com/NixOS/nixpkgs/pull/400408
base-commit: a4ceb802d8b690269e811d671fcbbe9817ed53b8
