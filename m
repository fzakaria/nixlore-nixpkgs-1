From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lldb_14: fix broken bindings again
Date: Fri, 22 Dec 2023 01:16:23 +0000
Message-ID: <275936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275936
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

When reviewing #252015, I found that different patches are applied for fixing the `ModuleNotFoundError: No module named 'lldb'` issue on `lldb_14` in nixpkgs. It turns out that the patch in `pkgs/development/compilers/llvm/14` is less correct, since it leaves a copy of (broken) bindings in `$out`, while putting a copy of (working) bindings in `$lib`.

This PR technically reverts the fix in https://github.com/NixOS/nixpkgs/pull/207863/commits/74616a18ab828ff01ff9c9b050974ffaa8b98862. After this PR is merged, #252015 should be rebased so that `lldb_{14,15,16,17}` contains the exact same patch.

Before this PR:
```bash
$ nix-build -A llvmPackages_14.lldb.lib
$ ls result-lib/
lib
$ ls result-lib/lib # looks good
lua  python3.11

$ nix-build -A llvmPackages_14.lldb
$ ls result/ # wtf is lib???
bin  lib  share
$ ls result/lib # WTF???
lua  python3.11
```
After this PR:
```bash
$ nix-build -A llvmPackages_14.lldb.lib
$ ls result-lib/
lib

$ nix-build -A llvmPackages_14.lldb
$ ls result/
bin  share
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/275936
base-commit: bc3575c6cda0c5fc9e322c05d97df6a787066b3e
