From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] buildNpmPackage: add gitDepsLockfiles parameter
Date: Tue, 08 Apr 2025 14:34:42 +0000
Message-ID: <397116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397116
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Background

Me and a friend are trying to package Overleaf and we're not sure how to proceed.

Overleaf has Git dependencies in its `package.json` file that have build scripts but do not have a `package-lock.json` file, and fetch-npm-deps doesn't support that because it would not be reproducible.

There is existing work in https://github.com/NixOS/nixpkgs/pull/216889 that adds a Python script that finds the Git dependencies in `package.json`, clones them, modifies the root `package.json` to point to the clones, then runs `npm install` to update the root `package-lock.json` with the Git dependencies' transitive (development) dependencies. Then that patched `package-lock.json` is committed to Nixpkgs.

While trying to reuse the work on this PR, I wondered if another approach would be to have each Git dependency have its own `package-lock.json` committed to Nixpkgs and inject them just before NPM runs `npm ci` for them. I think this approach could be cleaner cleaner because:
* There is already a patch for NPM to patch the shebangs just before `npm ci` is ran for Git dependencies.
* In theory, Git dependencies could have transitive devDependencies for the same package but different versions which would fail with a single `package-lock.json`.

## Implementation

This adds an option to `buildNpmPackage` to inject `package-json.lock` files for Git dependencies to allow for building NPM packages with Git dependencies that have install scripts but no `package-lock.json`.

While we're at it, we noticed that Overleaf has dependencies with install scripts with shebangs that don't work on NixOS. For example, see https://github.com/overleaf/codemirror-emacs/blob/7b2b409ed2ed081224bfe3c1726bdc9a43ab9205/bin/build.js#L1, so I added a commit that modifies the NPM patch to also run patchShebang at the root of the Git clone of the dependency before running "npm ci".

## Question

I'm making this PR to kindly ask for guidance on how to proceed for Overleaf. What do you think of this change? Or should we try to patch upstream? There are at least 5 Git dependencies to patch and the Overleaf developers don't always seem to respond quickly (sometimes they haven't responded to PRs in years unfortunately :cry:) so it could take time.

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
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/397116
base-commit: 64a7b297e65230d683e7af6af22ca5ccca3a5c41
