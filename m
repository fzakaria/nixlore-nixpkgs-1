From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] buildGoModule: find build/test targets with `go list`
Date: Sun, 28 Jan 2024 16:39:06 +0000
Message-ID: <284568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284568
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of problem

`buildGoModule` uses the internal `getGoDirs` function to find targets to build/test:

https://github.com/NixOS/nixpkgs/blob/b914a998ec98a873dcb05e3b33091f709acad1a4/pkgs/build-support/go/module.nix#L224-L232

#### No/not all relevant tests executed when `subPackage` is set

If the `subPackages` attribute is set, we will call `go test` on the specified subpackages.

This problematic as a common pattern in Go is to place the `main` packages of binaries in a `cmd` directory, often without test files. The most common pattern to test Go could is likely executing `go test ./...` in the module root directory to recursively tests all packages of the module. When we only test the `main` packages, we are likely missing many relevant tests for that binary.

#### Using `find` to find targets for Go does not respect Go conventions

When using `find` to discover packages to build, Go conventions will be ignored. Most Go commands will stop to recurse into submodules, and the dependency derivation will only contain the dependencies of the main module.

As a result, such packages must currently be explicitly excluded. In the following example, `vendored/toml` is a submodule:

https://github.com/NixOS/nixpkgs/blob/26f8f975be667287034b1d6db2e7eb3d8b3ac4b1/pkgs/by-name/gl/glauth/package.nix#L31-L33

#### Test performance

Right now we test each package in separate as we invoke the `go test` command for each package. This is slow and really bad for build time in cases where there are many packages but each package has only a few or no fast tests. While packages from different tests can run in parallel, tests within a package are executed sequentially by default. When we pass all the packages to the go command and just invoke it once, Go has the chance to parallelize test execution.

## Description of changes

- Use `go list` to discover packages, both for builds and tests.
- For tests, we use a more sophisticated `go list` expression to identify the packages that our built targets actually depend on. This is an optimization over running tests for the full module which will save us some time when building a binary with only some local dependencies in a bigger Go module.

## Open TODOs

- [ ] Fix failing tests (~300-400). Mostly need to exclude tests with network etc.
- [x] Re-enable `excludedPackages`
- [x] Pass flags to `go list`
- [ ] Add documentation
- [ ] Migrate most packages from `excludedPackage` to `subPackages` (followup PR) and document that `subPackages` is prefered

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/284568
base-commit: d9e7a2a88ab0c125ec1524394c3173ee6879f651
