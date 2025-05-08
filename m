From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lib.modules: init `mkAliasDefinitionsWith`; simplify `doRename`; add `withLocation`
Date: Thu, 08 May 2025 18:20:15 +0000
Message-ID: <405317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405317
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR refactors `doRename`, `mkAliasDefinitions`, `mkAliasAndWrapDefinitions`, & `mkAliasAndWrapDefsWithPriority` to use a new common/shared configurable implementation: `mkAliasDefinitionsWith`

I've tried to introduce this function with a modern nix doc-comment, but I'm struggling to work out what the "current"/"correct" format is for function docs, as there's a lot of varying styles in existing docs. Feedback welcome on the best way to format and structure the doc-comment.

I've used the new configurable function to also implement a new `withLocation` option, which preserves the definition's original `file` location, using `lib.mkDefinition`. This is added and tested in a dedicated commit, but can be moved to another PR if preferred.

---

- **lib.modules: init `mkAliasDefinitionsWith`; simplify `doRename`**

Combine the impl of `mkAliasDefinitions` and `mkAliasAndWrapDefinitions` into a new function `mkAliasDefinitionsWith`.

This simplifies the `withPriority` condition in `doRename`.

- **lib.modules.mkAliasDefinitionsWith: add `withLocation` option**

Preserves the original file location of the transferred definitions.

Preserve definition locations by default in `doRename`.

Preserve the old behaviour in: `mkAliasDefinitions`, `mkAliasAndWrapDefinitions`, & `mkAliasAndWrapDefsWithPriority`

- **lib/tests/modules: remove unnecessary `warning` options from alias tests**

`mkRenamedOptionModule` can set the `warnings` option, if it is declared. `mkAliasOptionModule` will never define any warnings.

In either case, it is unnecessary to declare the option if we aren't _reading_ any warnings in the test.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - For functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
    - [x] `nix-build ./lib/tests/release.nix`
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/405317
base-commit: ff19162a93358305a7cae9e696ef63eeb55cdc8c
