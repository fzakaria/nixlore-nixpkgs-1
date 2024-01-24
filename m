From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] lzlib: 1.13 -> 1.14, plzip: 1.10 -> 1.11
Date: Wed, 24 Jan 2024 06:16:34 +0000
Message-ID: <283407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283407
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

### Lzlib
Changes in version 1.14:

   * In minilzip, file diagnostics have been reformatted as 'PROGRAM: FILE:
MESSAGE'.

   * In minilzip, diagnostics caused by invalid arguments to command-line
options now show the argument and the name of the option.

   * The option '-o, --output' of minilzip now preserves dates, permissions,
and ownership of the file when (de)compressing exactly one file.

   * It has been documented in the manual that it is the responsibility of
the program using lzlib to include before 'lzlib.h' some header that
declares the type 'uint8_t'. (Reported by Michal Górny).

   * The variable MAKEINFO has been added to configure and Makefile.in.

   * It has been documented in INSTALL that when choosing a C standard, the
POSIX features need to be enabled explicitly:
   ./configure CFLAGS+='--std=c99 -D_XOPEN_SOURCE=500'

### Plzip
Changes in version 1.11:

   * File diagnostics have been reformatted as 'PROGRAM: FILE: MESSAGE'.

   * Diagnostics caused by invalid arguments to command-line options now
show the argument and the name of the option.

   * The option '-o, --output' now preserves dates, permissions, and
ownership of the file when (de)compressing exactly one file.

   * The option '-o, --output' now creates missing intermediate directories
when writing to a file.

   * The variable MAKEINFO has been added to configure and Makefile.in.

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/283407
base-commit: 4359543dfdd6c70d2496876a15cf414bc8f50e4b
