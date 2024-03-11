From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/21] Proof of concept, refactor/extract `makeDerivationArgument`
Date: Mon, 11 Mar 2024 20:11:06 +0000
Message-ID: <295105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295105
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

A clean refactor of `make-derivation.nix` to extract a function that only generates the `derivation` argument.

See commit messages for some more details.

- This is research for https://github.com/NixOS/nixpkgs/issues/273815
  - Goal for this PR is to test a solution to cleanly and efficiently provide an improved `mkDerivation` that's compatible and does not duplicate any code unnecessarily.

Questions:

- Does ofborg agree?
   - It's a fairly clean refactor, so I expect it to, but I'm only human
   - **It agrees**

- What's the possible performance impact?
   - I've "doubled" the `removeAttrs` call and I've added at least three function calls.
   - Performance can be regained later by using a derivation making function that omits meson and cmake attributes (unless requested by user in a modular way), although this is hard to measure ahead of time.
   - **Not significant**
   - **Optimizations possible**

- Would it be cleaner to refactor the other way around?
   - I might call what I've done "inside out", pulling out a variable into a function of its scope, and then going from there.
     This is the most mechanical and therefore more reliable method.
     However, now that we know the end state of the small `mkDerivation` function, we could
       - Start over
       - Rename `mkDerivation` to `makeDerivationArgument`
       - Strip all the undesired bits and bobs
       - Copy `mkDerivation` from this PR
       - End up with a diff that's
          - smaller
          - a very good git blame for the most relevant parts that go into the actual derivation
          - *maybe* not a great git blame for the other things like `passthru`, or maybe it's fine, being near the end, and already nicely indented
  - **Will follow up**

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/295105
base-commit: ef12e2a9307b8af59c0e4f49845b95c3c9a8c028
