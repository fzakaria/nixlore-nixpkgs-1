From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] compiler-explorer: init at 10723
Date: Thu, 22 Feb 2024 20:51:07 +0000
Message-ID: <290706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290706
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

## Things done
This new package allows to run a local copy of [godbolt](https://compiler-explorer.com/)  in nix, using nix-available compilers.

I created a derivation that allows compiler-explorer to be executed from cli using the command "compiler-explorer".
This PR introduces the following languages:
GCC- for c and c++ versions gcc48 gcc49 gcc6 gcc7 gcc8 gcc9 gcc10 gcc11 gcc12 gcc13
CLANG- for c and c++ versions clang_9 clang_11 clang_12 clang_13 clang_14 clang_15 clang_16 clang_17
GO- 13 (or latest in nixpkgs)
Python- 3.11.5 (or latest in nixpkgs)
Rust- 1.75.0 (or latest in nixpkgs)

Since this is a quite special package, since it requires a lot of configuration, I used the "Import From Derivation" pattern, that has been discouraged, but I think that it really makes sense here since each one of the compilers needs its own configuration.

Since c/c++ share a lot, I've done special work there to try to simplify it.

I had to rely on some python scripting to go around my knowledge on nix lang itself, if someone finds a way to transform the python scripts to pure nix, I'll be more than happy to change it (If I have time I'll revisit it and maybe fix it myself)

I hope this PR is welcomed :)

Feel welcome to contribute to this PR.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/290706
base-commit: cd8e7e7fbbc9a594b4fd3337ef84dd2c6454a93b
