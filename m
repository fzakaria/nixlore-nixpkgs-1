From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/modules: add `definedOptionsOnly` option to `evalModules`
Date: Sat, 10 Aug 2024 23:29:03 +0000
Message-ID: <333799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333799
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds a new _`definedOptionsOnly`_ argument to `evalModules` and `types.submoduleWith`, defaulting to false. When set to true _undefined_ options are filtered from the final merged config instead of being present as stubs that throw "used but not defined" when evaluated.

Fixes #158598

See also: #158594, #257511

### Motivation

In [Nixvim](https://github.com/nix-community/nixvim), we have a number of freeform ([rfc42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md)-style) `settings` options. Most of these have a number of sub-options declared, however we only want these to show up in the generated lua tables when actually defined.

To clarify, nixvim has a philosophy of only generating lua config when explicitly enabled via its nix options. Up until now, we've been using sub-options that default to `null` and filtering out null values, however this has some issues:

- Filtering null values isn't enough when dealing with _nested_ sub-options, we also need to filter empty attrs
- Filtering empty attrs is problematic if users wish to define an empty lua table
- Filtering null also isn't ideal, because users may wish to define `null` to represent lua's `nil`

Instead, I would like for nixvim to use sub-options _without_ a default, but only include them in the resulting config when defined.

This was originally discussed in [this matrix thread](https://matrix.to/#/!wfudwzqQUiJYJnqfSY:nixos.org/$mVuETvj4dPJNF6ZUdVEVvWmp07L5G3X-6y0bk-NmCP4?via=nixos.org&via=matrix.org&via=nixos.dev).

I'm sure this would also be useful for some nixos and home-manager submodules.

### Can it be a `_module` option?

Currently, I expose the configured value via a **read-only** option `_module.definedOptionsOnly`, however due to infinite recursion we cannot _use_ this as a read-write option that **actually decides** which behaviour to use.

Having this as an `evalModules` arg is kinda ugly, but I can't think of a way we could define it as a module option without running into infinite recursion.

More specifically, because `config` changes its actual _shape_ (which attrs are present) based on whether we're filtering out undefined options, we cannot use it recursively to evaluate options from modules that depend on `config`.

### Custom attr filtering

Additionally, I had to write a custom filtering function, as `filterAttrsRecursive` wasn't powerful enough to filter out option leaf-nodes based on `isDefined` and branch-nodes that are empty _after_ filtering the leaves. Should I create a PR to offer a `filterAttrsWith` function in the public lib?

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
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/333799
base-commit: 6852bdc3491ad10a5687ef30c2bbb8d5a0872db4
