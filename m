From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.types: add mergeTypes, a commutative type merger
Date: Sat, 05 Oct 2024 14:03:35 +0000
Message-ID: <346674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346674
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I worked on this change while trying to make `lib.types.coercedTo` mergeable by "propagating" a type merge to its final type (e.g. allowing to merge `coercedTo … … (submodule …)` with `submodule …`), which is way more easy to implement if the `coercedTo.typeMerge` function gets always called. Before this change, this was not guranteed, making `coercedTo` mergeable really hard, as discussed [here](https://github.com/NixOS/nixpkgs/pull/21875#issuecomment-276533560).

While researching, I did not find any reason which was already discussed on GitHub, why the type merging mechanism should not attempt to behave commutative. To be precise, I only found the discussion mentioned earlier and [this PR where one reviewer avoided to answer the question if type merging should behave commutative or not](https://github.com/NixOS/nixpkgs/pull/18380#discussion_r78278248).

So I propose this change as it seems to me as a rather obvious solution to the problem of commutative. To be more precise, this emulates the same behavior implemented in some programming languages which support operator overlading. E.g. Python supports operator overloading with [special method names](https://docs.python.org/3/reference/datamodel.html#special-method-names) where, for the case of binary operators, [one can return `NotImplemented`](https://docs.python.org/3/reference/datamodel.html#object.__lt__) to make Python to attempt to call the respective reflective operator of the other argument. My implementation here leverages that `typeMerge` is already expected to return `null` when type merging is not supported.

## Things done

This PR adds the new helper method `lib.types.mergeTypes`.

This helper method establishes type merging to be more commutative by probing both types’ typeMerge functions. The first non-null result is returned.
This makes typeMerge more to a internal implementation detail.

All obvious calls to typeMerge in nixpkgs are also replaced with calls to mergeTypes, to establish this more commutative behavior in the module system.

As of now, all typeMerge implementations already behaved commutative, so this does not introduce new functionality by itself. But this improvement makes it possible to introduce one-sided type merging capabilities in the future.

- Built on platform(s)
  - [ ] x86_64-linux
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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

I ran following tests for verifying that this change does not break the module system:
- `nix-build lib/tests/release.nix` (to ensure basic functionality of the module system)
- `nix build .#nixosTests.acme` (as an exemplary NixOS test)

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/346674
base-commit: abb127146b0f17f7e817a9f5f08fa6ec2e07f27b
