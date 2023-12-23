From: "Bak-Jin-Hyeong" <Bak-Jin-Hyeong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_=E2=80=9Cnix-env_--upgrade=E2=80=9D_says_=E2=80=9CUnsupport?= =?utf-8?q?ed_Nix_system:_aarch64-darwin=E2=80=9D?=
Date: Sat, 23 Dec 2023 07:20:42 +0000
Message-ID: <274817.c1868228718@nixpkgs.nixlore.dev>
In-Reply-To: <274817@nixpkgs.nixlore.dev>
References: <274817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274817#issuecomment-1868228718
X-GitHub-Login: Bak-Jin-Hyeong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case, the same symptom repeats even if I uninstall and reinstall nix.

```sh
$ nix-env --upgrade --dry-run --show-trace
(dry run; not doing anything)
error:
       … while trying to find an upgrade for 'zoxide-unstable-2023-11-20'

       … from call site

         at /nix/store/55swk71whn1hppd70x14ld9k6f0413dw-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:530:10:

          529|
          530|   meta = checkMeta.commonMeta { inherit validity attrs pos references; };
             |          ^
          531|   validity = checkMeta.assertValidity { inherit meta attrs; };

       … while calling 'commonMeta'

         at /nix/store/55swk71whn1hppd70x14ld9k6f0413dw-nixpkgs/nixpkgs/pkgs/stdenv/generic/check-meta.nix:452:16:

          451|   #   validity = checkMeta.assertValidity { inherit meta attrs; };
          452|   commonMeta = { validity, attrs, pos ? null, references ? [ ] }:
             |                ^
          453|     let

       … from call site

         at /nix/store/55swk71whn1hppd70x14ld9k6f0413dw-nixpkgs/nixpkgs/pkgs/top-level/all-packages.nix:7349:21:

         7348|   cudaPackages_11_8 = callPackage ./cuda-packages.nix { cudaVersion = "11.8"; };
         7349|   cudaPackages_11 = recurseIntoAttrs cudaPackages_11_8;
             |                     ^
         7350|

       … while calling 'recurseIntoAttrs'

         at /nix/store/55swk71whn1hppd70x14ld9k6f0413dw-nixpkgs/nixpkgs/lib/attrsets.nix:1169:5:

         1168|     # An attribute set to scan for derivations.
         1169|     attrs:
             |     ^
         1170|     attrs // { recurseForDerivations = true; };

       … from call site

         at /nix/store/55swk71whn1hppd70x14ld9k6f0413dw-nixpkgs/nixpkgs/pkgs/top-level/all-packages.nix:7348:23:

         7347|   cudaPackages_11_7 = callPackage ./cuda-packages.nix { cudaVersion = "11.7"; };
         7348|   cudaPackages_11_8 = callPackage ./cuda-packages.nix { cudaVersion = "11.8"; };
             |                       ^
         7349|   cudaPackages_11 = recurseIntoAttrs cudaPackages_11_8;

       … while calling 'callPackageWith'

         at /nix/store/55swk71whn1hppd70x14ld9k6f0413dw-nixpkgs/nixpkgs/lib/customisation.nix:153:35:

          152|   */
          153|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          154|     let

       … from call site

         at /nix/store/55swk71whn1hppd70x14ld9k6f0413dw-nixpkgs/nixpkgs/lib/trivial.nix:440:7:

          439|     { # TODO: Should we add call-time "type" checking like built in?
          440|       __functor = self: f;
             |       ^
          441|       __functionArgs = args;

       … while calling anonymous lambda

         at /nix/store/55swk71whn1hppd70x14ld9k6f0413dw-nixpkgs/nixpkgs/lib/customisation.nix:96:17:

           95|     in
           96|     mirrorArgs (origArgs:
             |                 ^
           97|     let

       … from call site

         at /nix/store/55swk71whn1hppd70x14ld9k6f0413dw-nixpkgs/nixpkgs/lib/customisation.nix:98:16:

           97|     let
           98|       result = f origArgs;
             |                ^
           99|

       … while calling anonymous lambda

         at /nix/store/55swk71whn1hppd70x14ld9k6f0413dw-nixpkgs/nixpkgs/pkgs/top-level/cuda-packages.nix:23:1:

           22| # I've (@connorbaker) attempted to do that, though I'm unsure of how this will interact with overrides.
           23| {
             | ^
           24|   callPackage,

       … from call site

         at /nix/store/55swk71whn1hppd70x14ld9k6f0413dw-nixpkgs/nixpkgs/pkgs/top-level/cuda-packages.nix:118:18:

          117|
          118|   cudaPackages = customisation.makeScope newScope (
             |                  ^
          119|     fixedPoints.extends composedExtension passthruFunction

       … while calling 'makeScope'

         at /nix/store/55swk71whn1hppd70x14ld9k6f0413dw-nixpkgs/nixpkgs/lib/customisation.nix:317:25:

          316|   */
          317|   makeScope = newScope: f:
             |                         ^
          318|     let self = f self // {

       … from call site

         at /nix/store/55swk71whn1hppd70x14ld9k6f0413dw-nixpkgs/nixpkgs/lib/customisation.nix:318:16:

          317|   makeScope = newScope: f:
          318|     let self = f self // {
             |                ^
          319|           newScope = scope: newScope (self // scope);

       … while calling 'extends'

         at /nix/store/55swk71whn1hppd70x14ld9k6f0413dw-nixpkgs/nixpkgs/lib/fixed-points.nix:141:24:

          140|   */
          141|   extends = f: rattrs: self: let super = rattrs self; in super // f self super;
             |                        ^
          142|

       … from call site

         at /nix/store/55swk71whn1hppd70x14ld9k6f0413dw-nixpkgs/nixpkgs/lib/fixed-points.nix:141:67:

          140|   */
          141|   extends = f: rattrs: self: let super = rattrs self; in super // f self super;
             |                                                                   ^
          142|

       … while calling 'composeExtensions'

         at /nix/store/55swk71whn1hppd70x14ld9k6f0413dw-nixpkgs/nixpkgs/lib/fixed-points.nix:149:18:

          148|   composeExtensions =
          149|     f: g: final: prev:
             |                  ^
          150|       let fApplied = f final prev;

       … from call site

         at /nix/store/55swk71whn1hppd70x14ld9k6f0413dw-nixpkgs/nixpkgs/lib/fixed-points.nix:152:22:

          151|           prev' = prev // fApplied;
          152|       in fApplied // g final prev';
             |                      ^
          153|

       … while calling 'composeExtensions'

         at /nix/store/55swk71whn1hppd70x14ld9k6f0413dw-nixpkgs/nixpkgs/lib/fixed-points.nix:149:18:

          148|   composeExtensions =
          149|     f: g: final: prev:
             |                  ^
          150|       let fApplied = f final prev;

       … from call site

         at /nix/store/55swk71whn1hppd70x14ld9k6f0413dw-nixpkgs/nixpkgs/lib/fixed-points.nix:152:22:

          151|           prev' = prev // fApplied;
          152|       in fApplied // g final prev';
             |                      ^
          153|

       … while calling 'composeExtensions'

         at /nix/store/55swk71whn1hppd70x14ld9k6f0413dw-nixpkgs/nixpkgs/lib/fixed-points.nix:149:18:

          148|   composeExtensions =
          149|     f: g: final: prev:
             |                  ^
          150|       let fApplied = f final prev;

       … from call site

         at /nix/store/55swk71whn1hppd70x14ld9k6f0413dw-nixpkgs/nixpkgs/lib/fixed-points.nix:152:22:

          151|           prev' = prev // fApplied;
          152|       in fApplied // g final prev';
             |                      ^
          153|

       … while calling 'composeExtensions'

         at /nix/store/55swk71whn1hppd70x14ld9k6f0413dw-nixpkgs/nixpkgs/lib/fixed-points.nix:149:18:

          148|   composeExtensions =
          149|     f: g: final: prev:
             |                  ^
          150|       let fApplied = f final prev;

       … from call site

         at /nix/store/55swk71whn1hppd70x14ld9k6f0413dw-nixpkgs/nixpkgs/lib/fixed-points.nix:150:22:

          149|     f: g: final: prev:
          150|       let fApplied = f final prev;
             |                      ^
          151|           prev' = prev // fApplied;

       … while calling 'extension'

         at /nix/store/55swk71whn1hppd70x14ld9k6f0413dw-nixpkgs/nixpkgs/pkgs/development/cuda-modules/generic-builders/multiplex.nix:104:12:

          103|   extension =
          104|     final: _:
             |            ^
          105|     let

       … from call site

         at /nix/store/55swk71whn1hppd70x14ld9k6f0413dw-nixpkgs/nixpkgs/pkgs/development/cuda-modules/generic-builders/multiplex.nix:86:36:

           85|   # newestToOldestSupportedPackage :: List (AttrSet Packages)
           86|   newestToOldestSupportedPackage = lists.reverseList supportedPackages;
             |                                    ^
           87|

       … while calling 'reverseList'

         at /nix/store/55swk71whn1hppd70x14ld9k6f0413dw-nixpkgs/nixpkgs/lib/lists.nix:510:17:

          509|   */
          510|   reverseList = xs:
             |                 ^
          511|     let l = length xs; in genList (n: elemAt xs (l - n - 1)) l;

       … from call site

         at /nix/store/55swk71whn1hppd70x14ld9k6f0413dw-nixpkgs/nixpkgs/pkgs/development/cuda-modules/generic-builders/multiplex.nix:79:16:

           78|   # Get all of the packages for our given platform.
           79|   redistArch = flags.getRedistArch hostPlatform.system;
             |                ^
           80|

       … while calling 'getRedistArch'

         at /nix/store/55swk71whn1hppd70x14ld9k6f0413dw-nixpkgs/nixpkgs/pkgs/development/cuda-modules/flags.nix:136:5:

          135|   getRedistArch =
          136|     nixSystem:
             |     ^
          137|     if nixSystem == "aarch64-linux" then

       error: Unsupported Nix system: aarch64-darwin

```


```sh
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.2.0, macOS 14.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
