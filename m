From: "name-snrl" <name-snrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgs-lib/hocon: types refactoring
Date: Fri, 04 Jul 2025 17:56:55 +0000
Message-ID: <422474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422474
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I got error while trying to add list of attrs inside freeform type submodule using `pkgs.formats.hocon { }).type` as type inside `mkOption`.

I tried to fix it and initially came up with this:
```nix
{
  type =
    let
      includeType = lib.types.listOf (
        lib.mkOptionType {
          name = "hoconInclude";
          description = "hocon include statement";
          check = value: isAttrs value && value._type or null == "include";
          merge = lib.mergeEqualOption;
        }
      );
      type' =
        with lib.types;
        nullOr (oneOf [
          bool
          int
          float
          str
          path
          (listOf type')
          (attrsOf (either type' includeType))
        ])
        // {
          description = "HOCON value";
        };
    in
    lib.types.either type' includeType;
}
```
But then I realized: "It seems like there's no reason to implement `includeType` inside top-level type, because it just represents a set attribute from the base HOCON types." After that, I decided to just reuse the type from the JSON format, since HOCON is essentially human-readable JSON.

Regarding the types in lib: previously, `includeType` was defined as `types.attrs` with an additional check:
```nix
{
  includeType = addCheck attrs (x: (x._type or null) == "include");
}
```
But as noted in [NixOS Manual](https://nixos.org/manual/nixos/unstable/#sec-option-types-basic) it is depricated. So I created types that represents definitions for each mk<Name> functions. So instead, I created types that correspond to the definitions returned by the different `mk<Name>` functions. Also, I used `types.listOf` for include type because, as far as I understand, there's no way to use that type outside of a list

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
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/422474
base-commit: 736cea88d1e192d39c1802303a5a184cad525dda
