From: "c4710n" <c4710n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] elixir: enable Erlang compiler option - deterministic
Date: Fri, 01 Dec 2023 03:17:21 +0000
Message-ID: <271350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271350
X-GitHub-Login: c4710n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This PR is trying to:
+ remove all non-deterministic information from Elixir builds:
   - As the Erlang compiler doc said, the `deterministic` compiler option:
   > Omit the options and source tuples in the list returned by Module:module_info(compile), and reduce the paths in stack traces to the module name alone. **This option will make it easier to achieve reproducible builds.**
   - due to the reproducible nature of Nix, I don't provide an option to disable this.

+ improve the way to pass `ERL_COMPILER_OPTIONS`:
  - if we search `ERL_COMPILER_OPTIONS`, we will find [this line](https://github.com/plastic-forks/elixir/blob/9daef619419a505391094d19ebb578b449dea8d8/Makefile#L8).
  - and, `ERLC_OPTS` is the standard way to pass Erlang compiler options when building Elixir.
  - above mentioned line has already existed for 4 years, so there shouldn't be any compatibility issues. (The minimum version of Elixir supported by nixpkgs is 1.10, which is released at 2020/01/27)
---

Before this PR:
```
$ nix build .#legacyPackages.x86_64-darwin.elixir

$ rg "/nix/store/.*/erlang" result --files-with-matches --binary
result/lib/elixir/lib/elixir/ebin/elixir_parser.beam

# The BEAM file contains a source path to /nix/store/*erlang, which undermines the 
# benefits brought by mix release.
#
# Because, the elixir itself always references to erlang, due to Automatic Runtime 
# Dependencies, Erlang is always included as a runtime dependency.
#
# But, Erlang shouldn't be a runtime dependency when using mix release.
```
After this PR:
```
$ nix build .#legacyPackages.x86_64-darwin.elixir

$ rg "/nix/store/.*/erlang" result --files-with-matches --binary
# no more files referencing erlang. ;)
```
## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

### Priorities

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/271350
base-commit: 935a20db86b76997db0231320c16f83793130fce
