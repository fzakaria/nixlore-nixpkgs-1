From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/22] Feat/build deno package
Date: Thu, 15 May 2025 19:12:07 +0000
Message-ID: <407434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a new build-support helper for deno packages.
See the documentation changes for more details.

Issues that this PR does not solve:

1. I used deno and typescript for some of the more involved logic for pruning the FOD. Since the script has some dependencies, there will be those few extra downloads every time when making the deps build. Writing this directly with nix or some other language that compiles to a binary and is cached, would improve performance.
2. Also for pruning I am simply walking the directory tree synchronously. Doing it asynchronously or in parallel would probably improve pruning performance.
3. There is the option to make a binary build and the option to create an artifact inside the build and copy it to out (like a text file). But there is no option to make a library build.
4. There are some options for private registries, but the most useful one (IMO), the source overrides which `buildNpmPackage` has, is not one of them.
5. There is no equivalent to `importNpmLock` from `buildNpmPackage`. So every change to the dependencies in the project requires a change to the hash of the deps FOD. But, there is an error message, when this is forgotten.
6. Deno's internal logic for managing packages and their cache is not officially documented and not meant to be used as a stable api. So file formats and directory structures that this solution assumes can keep changing without notice. This means this solution will occasionally need fixing, when `pkgs.deno` is bumped and breaking changes were introduced by deno upstream.
7. This solution is not really concerned with backwards compatibility. All tests were made only with the most recent deno version (2.3.5).

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/407434
base-commit: 47718fe8858fa4642cd6a4f0b5a1173bad9ce8df
