From: "deemp" <deemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib: make option types overridable
Date: Mon, 01 Apr 2024 12:09:39 +0000
Message-ID: <300672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300672
X-GitHub-Login: deemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I have to modify `substSubmodules` when I modify a type.

### Steps To Reproduce
```nix
maxDepth = 100;

nestedListOf =
  elemType:
  let
    elems = lib.genList (_: null) maxDepth;
  in
  lib.foldl (
    t: _:
    lib.types.listOf (lib.types.either elemType t)
    // {
      description = "nested (max depth is ${toString maxDepth}) list of ${
        lib.types.optionDescriptionPhrase (class: class == "noun" || class == "composite") elemType
      }";
    }
  ) elemType elems;

nonEmptyListOf =
    elemType:
    let
      list = lib.types.coercedTo (nestedListOf elemType) lib.flatten (lib.types.nonEmptyListOf elemType);
    in
    list
    // {
      description = "nested (max depth is ${toString maxDepth}) non-empty when flattened list of ${
        lib.types.optionDescriptionPhrase (class: class == "noun") elemType
      }";
      substSubModules = m: nonEmptyListOf (elemType.substSubModules m);
    };
```
### Expected behavior

I don't need to write `substSubModules`.

I can `.override` and supply alternative `description` in the `mkOptionType` that constructs the `list` type.
```nix
nonEmptyListOf =
    elemType:
    let
      list = lib.types.coercedTo (nestedListOf elemType) lib.flatten (lib.types.nonEmptyListOf elemType);
    in
    list.override {
      description = "nested (max depth is ${toString maxDepth}) non-empty when flattened list of ${
        lib.types.optionDescriptionPhrase (class: class == "noun") elemType
      }";
    };
```
### Possible solution

- Make option types overridable.
  - Use `makeOverridable `.

### Additional context

I think https://github.com/NixOS/nixpkgs/issues/295872 can benefit from such overriding if hardcoded values like `<name>` and `<path>` become configurable via `mkOptionType` arguments.

### Notify maintainers

@roberth
@infinisil

### Metadata
```console
[user@system:~]$ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.0-39-generic, Ubuntu, 22.04.4 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.4`
 - nixpkgs: `not found`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300672
