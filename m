From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't rename / alias option trees
Date: Mon, 06 Jan 2025 06:42:00 +0000
Message-ID: <371355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371355
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

`mkAliasOptionModule` and friends can define options that siphon definitions from one place to another, but we don't have an equivalent for declarations.

This is particularly relevant for option trees that are meant to be extended by user declarations.

Example: rename `flake` to `outputs` in flake-parts. Many user modules declare their own flake attribute in `flake.foo`, but this would be masked by the alias option `flake` and ignored.
(Also currently the `from` sub-options are ignored because `flake` inherits the `freeformType` - https://github.com/NixOS/nixpkgs/pull/156533)

## Steps To Reproduce

Building on the flake.parts example use case:
```nix
  imports = [
    # Essentially `mkAliasOptionModule`
    (lib.doRename {
      from = ["flake"];
      to = ["outputs"];
      visible = true;
      warn = false;
      use = x: x;
      withPriority = true;
    })
  ];
```
## Expected behavior

I think we'd need to expose the actual declarations in the computed `options` nodes?
I couldn't find sufficient info in the `options` module argument.

Alternatively, we might do some sort of transformation while processing `options` in `evalModules` or its helpers.

## Additional context

## Metadata

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371355
