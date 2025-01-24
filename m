From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mkBinaryCache: support zstd and none as compression methods
Date: Fri, 24 Jan 2025 11:21:06 +0000
Message-ID: <376365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376365
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the third and final PR in my recent series improving the speed and correctness of `mkBinaryCache`, following on from https://github.com/NixOS/nixpkgs/pull/371082. This PR adds a `compression` argument to `mkBinaryCache`, allowing you to specify one of the following options: `xz`, `zstd`, or `none`. It also changes the default to `zstd`.

Nix has supported ZSTD compression since version 2.4, and Cachix switched over to it entirely in 2022; see [here](https://blog.cachix.org/posts/2022-12-19-zstd-compression/). It is much more performant than `xz`, the previous default. With this PR, we have the following results for building the following test expression:
```
time nix build --impure --expr 'with import ./. {}; mkBinaryCache { rootPaths = [hello curl emacs htop]; compression = "XXX"; }'
```
* `xz`: 18.82 seconds
* `zstd`: 2.35 seconds (**8x speedup** over xz)

I ran the same tests on a Mac Mini and got even more of a speedup:

* `xz`: 66.27s
* `zstd`: 5.67s (**11.7x speedup** over xz)

I added a couple new NixOS tests to test the new configurations. To fully test this PR, you can run:
```shell
nix-build -A nixosTests.binary-cache
nix-build -A nixosTests.binary-cache-no-compression
nix-build -A nixosTests.binary-cache-xz
```
## Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [X] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [X] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/376365
base-commit: dfb4b3286cb64f3d810329efbafa67af9b3cdef4
