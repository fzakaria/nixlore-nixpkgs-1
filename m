From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `types.uniq` ignores `merge`-based checks
Date: Sun, 28 Jan 2024 01:27:41 +0000
Message-ID: <284381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284381
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Input validation is done by two option type functions, `check` and `merge`.
`check` should only check up to WHNF.
`merge` performs all other checks lazily as it returns the head and possibly other checks in returned thunks such as attribute values.

`types.uniq` replaces `merge`, rendering any validation in `merge` completely ineffective.

### Steps To Reproduce

`module.nix`
```nix
{ lib, ... }:
let
  inherit (lib) mkOption types;
in
{
  options.foo = mkOption {
    type = types.uniq (types.attrsOf types.str);
  };
  config.foo = {
    a = true;
  };
}
```
```
nix-repl> (lib.evalModules { modules = [ ./module.nix ]; }).config.foo.a
true
```
 `true` is not a string! :boom:

### Expected behavior

`uniq` and `unique` run the `merge` function on the single definition.

### Screenshots

### Additional context

### Notify maintainers

@roberth @infinisil

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284381
