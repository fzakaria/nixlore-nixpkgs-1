From: "thomie" <thomie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] haskell-generic-builder: fix bug when buildTarget does not depend on library
Date: Sat, 22 Mar 2025 23:36:37 +0000
Message-ID: <392228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392228
X-GitHub-Login: thomie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Proposal
Run `./Setup configure ${buildTarget}` instead of   `./Setup configure`

### Justification

Currently, the generic builder essentially runs:
```
  ./Setup configure
  ./Setup build ${buildTarget}
  ./Setup copy
  ./Setup register
```
Now consider the scenario of a haskell package containing a library and an executable (`foo`), but the executable does not depend on the library. See the changes in `pkgs/test/haskell/setBuildTarget` for an example.

In case the nix package defines `buildTarget=foo`, the generic builder does configure the library (since it always configures all targets), but doesn't build it (it only builds the `foo` executable).

This causes a problem in the register step, because `Setup` will try to register a library that hasn't been built, and GHC will fail with:
```
      Error: Setup: '/nix/store/ah2iqzixws3fkhvlml0859hqzjjrvgsz-ghc-9.8.4/bin/ghc'
      exited with an error:
      <command line>: Could not find module ‘SomeModule’.
      Use -v to see a list of the files searched for.
```
To fix, we change the generic builder to run:
```
  ./Setup configure ${buildTarget}
  ./Setup build ${buildTarget}
  ./Setup copy
  ./Setup register
```
Should save some cpu cycles as well.

Relevant: https://github.com/NixOS/nixpkgs/pull/120249.

~~I'm afraid it will rebuild all haskell packages. I'm not sure what to do about that.~~

### Commits:
1. Add a new test
2. Demonstrate the bug
3. Fix the bug
~4. Prevent rebuilding too many packages (this commit should probably not be merged?)~

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x ] Tested, as applicable:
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/392228
base-commit: 0ffb4ba7a851bb89d082e00d55c00d0723b4b0ca
