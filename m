From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.evalModules: init transformImport, allow users to preprocess imports
Date: Fri, 27 Sep 2024 13:08:48 +0000
Message-ID: <344874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344874
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Fyi: i am not sure about the name. Feel free to suggest other ones.
- `transformImport`
- `prepareImport`
- `processImport`
- `importHandler`

Fixes: https://github.com/NixOS/nixpkgs/issues/196584

Add `transformImport` to evalModules.

This allows users to:

- Check imports.
- Transform imports.
- Use imports not supported natively, by downcasting/transforming their custom modules
- Improve ergonomics as shown in the linked issue.

Also note:

How NOT to use the preprocessing:
```nix
  eval = lib.evalModules {
    transformImport = module: if eval.config.foo == 42 then module else {};
```
This causes infinite recursion. Imports cannot depend on config results.

## Other considerations

- This adds another attribute to evalModules. (Performance impact should be minimal, as this is only a single pointer)
- Adds a little complexity.
- When using this for custom Modules, will always require their specific transform, which makes them less portable.

## Implementation Notes:

I needed to add more arguments to `collectModules`. I didn't know how to pass the options to collectModules otherwise.

Maybe a better approach would be to preserve compatibility of collectModules outside of evalModules / nixpkgs. I dont know if anyone uses it.
```nix
collectModules = collectModulesWith { };

collectModulesWith = {
  transformImport ? ...
}: ...
```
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
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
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
GitHub: https://github.com/NixOS/nixpkgs/pull/344874
base-commit: 14d4ef8a2e575a25d0a2bfa9ed790a21c6ddc41c
