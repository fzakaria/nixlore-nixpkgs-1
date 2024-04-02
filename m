From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tup: 0.7.11 -> 0.8
Date: Tue, 02 Apr 2024 08:43:51 +0000
Message-ID: <300904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300904
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Backwards incompatibility with variants:
 - The FUSE overlay variants have been removed in favor of explicit
variants. If you use variants on version v0.7.11 or earlier, you may need
to update your Tupfiles. See
https://gittup.org/tup/ex_explicit_variants.html for more details.

New features:
 - Variants now supported in Windows.
 - 'import' keyword to set a Tupfile variable to an environment variable.
 - 'tup compiledb' can create a compile_commands.json for third-party tools
to see compilation commands.
 - 'tup commandline' shows the commandline used to compile a file.
 - 'tup generate' can support building in a separate build directory (if
the project supports building with variants).
 - 'tup generate' can take an output list to limit what the script
generates (ie: a partial build script).
 - A single Lua state is now re-used during parsing and doesn't need to be
reinitialized for every Lua-based Tupfile.
 - Internal mtime tracking is now at nanosecond resolution (where supported
by the OS) instead of 1-second intervals.

Dependency updates:
 - Internal Lua version is now 5.4.6
 - Internal SQLite version is now 3.45.2
 - Internal PCRE version is now PCRE2 10.42 (The internal version is only
used by Windows by default)
 - External PCRE dependency is now libpcre2 instead of libpcre (Linux/OSX
by default, unless built with CONFIG_TUP_USE_SYSTEM_PCRE=n in which case
the internal version is used)

Bug fixes:
 - Fixed a bug that results in tup_entry_rm called on tupid X, which still
has refcount=1
 - ^o rules that fail with a monitor autoupdate no longer cause infinite
loops
 - Deleted files are now removed from the transient_list.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/300904
base-commit: 43f956227e7bbcb11aa54ce1294f6b5bdf6c8fad
