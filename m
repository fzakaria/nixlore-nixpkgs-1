From: "markusscherer" <markusscherer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] souffle: fix souffle-compile.py
Date: Sat, 16 Dec 2023 21:05:04 +0000
Message-ID: <274819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274819
X-GitHub-Login: markusscherer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

`souffle` currently does not work (especially if executed in an environment where `python3` is not in the `$PATH`).
```bash
$ echo -e '.decl A(X: number)\n.output A\nA(1).' > A.dl
$ souffle -o A A.dl
unable to execute tool <python3 /nix/store/a2ziimpqrichy14h8x6sjd3ld6nvrqrc-souffle-2.4.1/bin/souffle-compile.py>
```
Similarily, manually generating the `.cpp` file and compiling it does not work
```bash
$ souffle -g A.cpp A.dl
$ souffle-compile.py A.cpp -o A
zsh: /nix/store/a2ziimpqrichy14h8x6sjd3ld6nvrqrc-souffle-2.4.1/bin/souffle-compile.py: bad interpreter: /var/empty/bin/env: no such file or directory
```
Both of these problems are caused by `python3` not being in `buildInputs` (and `toolsPath`, respectively).

Unfortunately, there is a second problem: when `souffle-compile.py` is generated, paths from the derivation's environment are saved as include paths.
These paths, however, are not available at runtime.
I wrote a patch for the `cmake` configuration, which works but maybe is not the most elegant way to do it.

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
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/274819
base-commit: 5dd0b7ee38d8dd8612e2ce0bc3816b7818d5c7b0
