From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-env upgrade fails on darwin
Date: Sun, 24 Dec 2023 07:17:21 +0000
Message-ID: <276413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276413
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Recently, `nix-env upgrade` always fails on darwin with `error: Unsupported Nix system: x86_64-darwin`.
Via bitsecting it seems introduced by 8e800cedaf24f5ad9717463b809b0beef7677000 .

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-env -u -f . --dry-run --show-trace`

### Log details
```console
❯ nix-env -u -f . --dry-run --show-trace
(dry run; not doing anything)
error:
       … while trying to find an upgrade for 'nix-2.19.2'

       … from call site

         at /Users/monson/Projects/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:530:10:

          529|
          530|   meta = checkMeta.commonMeta { inherit validity attrs pos references; };
             |          ^
          531|   validity = checkMeta.assertValidity { inherit meta attrs; };

       … while calling 'commonMeta'

         at /Users/monson/Projects/nixpkgs/pkgs/stdenv/generic/check-meta.nix:439:16:

          438|   #   validity = checkMeta.assertValidity { inherit meta attrs; };
          439|   commonMeta = { validity, attrs, pos ? null, references ? [ ] }:
             |                ^
          440|     let

       … from call site

         at /Users/monson/Projects/nixpkgs/pkgs/top-level/all-packages.nix:7318:21:

         7317|   cudaPackages_11_8 = callPackage ./cuda-packages.nix { cudaVersion = "11.8"; };
         7318|   cudaPackages_11 = recurseIntoAttrs cudaPackages_11_8;
             |                     ^
         7319|

       … while calling 'recurseIntoAttrs'

         at /Users/monson/Projects/nixpkgs/lib/attrsets.nix:1073:5:

         1072|     # An attribute set to scan for derivations.
         1073|     attrs:
             |     ^
         1074|     attrs // { recurseForDerivations = true; };

       … from call site

         at /Users/monson/Projects/nixpkgs/pkgs/top-level/all-packages.nix:7317:23:

         7316|   cudaPackages_11_7 = callPackage ./cuda-packages.nix { cudaVersion = "11.7"; };
         7317|   cudaPackages_11_8 = callPackage ./cuda-packages.nix { cudaVersion = "11.8"; };
             |                       ^
         7318|   cudaPackages_11 = recurseIntoAttrs cudaPackages_11_8;

       … while calling 'callPackageWith'

         at /Users/monson/Projects/nixpkgs/lib/customisation.nix:153:35:

          152|   */
          153|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          154|     let

       … from call site

         at /Users/monson/Projects/nixpkgs/lib/trivial.nix:430:7:

          429|     { # TODO: Should we add call-time "type" checking like built in?
          430|       __functor = self: f;
             |       ^
          431|       __functionArgs = args;

       … while calling anonymous lambda

         at /Users/monson/Projects/nixpkgs/lib/customisation.nix:96:17:

           95|     in
           96|     mirrorArgs (origArgs:
             |                 ^
           97|     let

       … from call site

         at /Users/monson/Projects/nixpkgs/lib/customisation.nix:98:16:

           97|     let
           98|       result = f origArgs;
             |                ^
           99|

       … while calling anonymous lambda

         at /Users/monson/Projects/nixpkgs/pkgs/top-level/cuda-packages.nix:23:1:

           22| # I've (@connorbaker) attempted to do that, though I'm unsure of how this will interact with overrides.
           23| {
             | ^
           24|   callPackage,

       … from call site

         at /Users/monson/Projects/nixpkgs/pkgs/top-level/cuda-packages.nix:114:18:

          113|
          114|   cudaPackages = customisation.makeScope newScope (
             |                  ^
          115|     fixedPoints.extends composedExtension passthruFunction

       … while calling 'makeScope'

         at /Users/monson/Projects/nixpkgs/lib/customisation.nix:317:25:

          316|   */
          317|   makeScope = newScope: f:
             |                         ^
          318|     let self = f self // {

       … from call site

         at /Users/monson/Projects/nixpkgs/lib/customisation.nix:318:16:

          317|   makeScope = newScope: f:
          318|     let self = f self // {
             |                ^
          319|           newScope = scope: newScope (self // scope);

       … while calling 'extends'

         at /Users/monson/Projects/nixpkgs/lib/fixed-points.nix:141:24:

          140|   */
          141|   extends = f: rattrs: self: let super = rattrs self; in super // f self super;
             |                        ^
          142|

       … from call site

         at /Users/monson/Projects/nixpkgs/lib/fixed-points.nix:141:67:

          140|   */
          141|   extends = f: rattrs: self: let super = rattrs self; in super // f self super;
             |                                                                   ^
          142|

       … while calling 'composeExtensions'

         at /Users/monson/Projects/nixpkgs/lib/fixed-points.nix:149:18:

          148|   composeExtensions =
          149|     f: g: final: prev:
             |                  ^
          150|       let fApplied = f final prev;

       … from call site

         at /Users/monson/Projects/nixpkgs/lib/fixed-points.nix:152:22:

          151|           prev' = prev // fApplied;
          152|       in fApplied // g final prev';
             |                      ^
          153|

       … while calling 'composeExtensions'

         at /Users/monson/Projects/nixpkgs/lib/fixed-points.nix:149:18:

          148|   composeExtensions =
          149|     f: g: final: prev:
             |                  ^
          150|       let fApplied = f final prev;

       … from call site

         at /Users/monson/Projects/nixpkgs/lib/fixed-points.nix:152:22:

          151|           prev' = prev // fApplied;
          152|       in fApplied // g final prev';
             |                      ^
          153|

       … while calling 'composeExtensions'

         at /Users/monson/Projects/nixpkgs/lib/fixed-points.nix:149:18:

          148|   composeExtensions =
          149|     f: g: final: prev:
             |                  ^
          150|       let fApplied = f final prev;

       … from call site

         at /Users/monson/Projects/nixpkgs/lib/fixed-points.nix:152:22:

          151|           prev' = prev // fApplied;
          152|       in fApplied // g final prev';
             |                      ^
          153|

       … while calling 'composeExtensions'

         at /Users/monson/Projects/nixpkgs/lib/fixed-points.nix:149:18:

          148|   composeExtensions =
          149|     f: g: final: prev:
             |                  ^
          150|       let fApplied = f final prev;

       … from call site

         at /Users/monson/Projects/nixpkgs/lib/fixed-points.nix:150:22:

          149|     f: g: final: prev:
          150|       let fApplied = f final prev;
             |                      ^
          151|           prev' = prev // fApplied;

       … while calling 'extension'

         at /Users/monson/Projects/nixpkgs/pkgs/development/cuda-modules/generic-builders/multiplex.nix:104:12:

          103|   extension =
          104|     final: _:
             |            ^
          105|     let

       … from call site

         at /Users/monson/Projects/nixpkgs/pkgs/development/cuda-modules/generic-builders/multiplex.nix:86:36:

           85|   # newestToOldestSupportedPackage :: List (AttrSet Packages)
           86|   newestToOldestSupportedPackage = lists.reverseList supportedPackages;
             |                                    ^
           87|

       … while calling 'reverseList'

         at /Users/monson/Projects/nixpkgs/lib/lists.nix:509:17:

          508|   */
          509|   reverseList = xs:
             |                 ^
          510|     let l = length xs; in genList (n: elemAt xs (l - n - 1)) l;

       … from call site

         at /Users/monson/Projects/nixpkgs/pkgs/development/cuda-modules/generic-builders/multiplex.nix:79:16:

           78|   # Get all of the packages for our given platform.
           79|   redistArch = flags.getRedistArch hostPlatform.system;
             |                ^
           80|

       … while calling 'getRedistArch'

         at /Users/monson/Projects/nixpkgs/pkgs/development/cuda-modules/flags.nix:136:5:

          135|   getRedistArch =
          136|     nixSystem:
             |     ^
          137|     if nixSystem == "aarch64-linux" then

       error: Unsupported Nix system: x86_64-darwin
```
### Additional context
I guess cuda-modules somehow contaminating common libs, then it cause failure on unsupported system darwin.
`nix-env install` is fine, only `upgrade` fails, it may blame the version checking mechanism.

### Notify maintainers

@ConnorBaker

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.19.2`
 - channels(monson): `"nixpkgs"`
 - nixpkgs: `/Users/monson/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276413
