From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_00/14]_u-config:_0.33.1_=E2=86=92_0.34.0?=
Date: Sun, 06 Apr 2025 18:23:03 +0000
Message-ID: <396618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396618
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update to latest upstream release ~[0.33.3](https://github.com/skeeto/u-config/releases/tag/v0.33.3)~ [0.34.0](https://github.com/skeeto/u-config/releases/tag/v0.34.0),
- build without using Makefile as per [upstream recommendation](https://github.com/skeeto/u-config/blob/master/Makefile),
- enable building of libc‐free pkg-config versions,
- fetch using `fetchurl` to allow usage during bootstrapping,
- supplement `pkg.m4` from pkgconf,
- wrap with `pkg-config-wrapper`,
- enable package tests,
- install man page,
- provide update script,
- provide `meta.mainProgram`, and
- add @marcin-serwin and @illdefined as co‐maintainers.

This removes the dependency on `pkg-config`, which was only needed to determine the default module path. This isn’t particularly useful with Nix as the module search path is constructed dynamically.

~Version 0.33.3 unfortunately lacks support for `--list-all` and `--list-package-names` which was only [introduced recently](https://github.com/skeeto/u-config/commit/7d20a73a2a7132e9ce2619b23ee72b21ea8e4682).~ With 0.34.0 it should however be possible to build nixpkgs with `u-config` as pkg-config replacement:
```nix
final: prev: {
  pkg-config = final.u-config;
}
```
~We could update the package to the current master if we don’t want to wait for the next release.~

~I haven’t figured out yet how to build the libc‐free versions using Clang / LLVM. The `--disable-simplify-libcalls` optimisation flag can be used to disable generation of calls to `memset()` and `memcpy()` libc functions by LLVM, but there appears to be no way to pass it through Clang.~

~For GCC `-fno-tree-loop-distribute-patterns` should be sufficient to prevent replacement of memset‐ / memcpy‐style code patterns with library calls even at higher optimisation levels.~

~I haven’t bothered with the Windows variants as I have no means to test them.~

This includes the changes from #357648 by @marcin-serwin.

Resolves #396636.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/396618
base-commit: e863e0fe1e9e24fc58e17e7abac6ce0024e87e7b
