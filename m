From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: godot3-mono.nugetSource.meta (and maybe others?): error: infinite recursion encountered
Date: Fri, 29 Dec 2023 22:41:53 +0000
Message-ID: <277628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277628
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I was trying to fetch metadata for various packages for analysis and noticed that at least `godot3-mono.nugetSource.meta` attribute is failing with infinite recursion.

The reproducer against `nixpkgs-unstable`:
```
$ nix-instantiate --eval --expr 'with import <nixpkgs> {}; godot3-mono.nugetSource.meta' --show-trace
error:
       … while evaluating the attribute 'nugetSource.meta'

         at /nix/store/l71dakfm3vy5akarlqxqgqi7pdq1cblg-source/pkgs/build-support/dotnet/make-nuget-source/default.nix:29:5:

           28|   } // { # We need data from `$out` for `meta`, so we have to use overrides as to not hit infinite recursion.
           29|     meta = nuget-source.meta // {
             |     ^
           30|       licenses = let

       … in the left operand of the update (//) operator

         at /nix/store/l71dakfm3vy5akarlqxqgqi7pdq1cblg-source/pkgs/build-support/dotnet/make-nuget-source/default.nix:29:30:

           28|   } // { # We need data from `$out` for `meta`, so we have to use overrides as to not hit infinite recursion.
           29|     meta = nuget-source.meta // {
             |                              ^
           30|       licenses = let

       … while evaluating the attribute 'meta'

         at /nix/store/l71dakfm3vy5akarlqxqgqi7pdq1cblg-source/pkgs/build-support/dotnet/make-nuget-source/default.nix:29:5:

           28|   } // { # We need data from `$out` for `meta`, so we have to use overrides as to not hit infinite recursion.
           29|     meta = nuget-source.meta // {
             |     ^
           30|       licenses = let

       error: infinite recursion encountered

       at /nix/store/l71dakfm3vy5akarlqxqgqi7pdq1cblg-source/pkgs/build-support/dotnet/make-nuget-source/default.nix:29:5:

           28|   } // { # We need data from `$out` for `meta`, so we have to use overrides as to not hit infinite recursion.
           29|     meta = nuget-source.meta // {
             |     ^
           30|       licenses = let
```
### Expected behavior

Ideally metadata should evaluate successfully (or report an error with a `throw` function or equivalent, then `builtins.tryEval` could skip it).

### Notify maintainers

Not sure who the maintainer is. Trying recent contributors to `pkgs/build-support/dotnet/make-nuget-source/default.nix`.

@IvarWithoutBones, @raphaelr and @SuperSandro2000

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.8, NixOS, 24.05 (Uakari), 24.05.20231229.6e62521`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `""`
 - channels(slyfox): `""`
 - nixpkgs: `/run/current-system/sw/share/nixos-flakes/inputs/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277628
