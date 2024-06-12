From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-lib test `pkgs/top-level/release-attrpaths-superset.nix` infinite recurses on eval-system=aarch64-darwin
Date: Wed, 12 Jun 2024 04:52:32 +0000
Message-ID: <319147.c2162101821@nixpkgs.nixlore.dev>
In-Reply-To: <319147@nixpkgs.nixlore.dev>
References: <319147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319147#issuecomment-2162101821
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lf- Please try with #319220, I was able to use that command until I got:
```
trace: warning: tryEval failed at: tests.pkg-config.defaultPkgConfigPackages
error:
       … while calling the 'map' builtin

         at /home/ross/ExpidusOS/nixpkgs/pkgs/top-level/release-attrpaths-superset.nix:193:5:

          192|   names =
          193|     map (path: (lib.concatStringsSep "." path)) paths;
             |     ^
          194|

       … from call site

         at /home/ross/ExpidusOS/nixpkgs/pkgs/top-level/release-attrpaths-superset.nix:190:10:

          189|       [ "pkgsMusl" "stdenv" ]
          190|     ] ++ justAttrNames [] filtered;
             |          ^
          191|

       … while calling 'justAttrNames'

         at /home/ross/ExpidusOS/nixpkgs/pkgs/top-level/release-attrpaths-superset.nix:131:25:

          130|   #
          131|   justAttrNames = path: value:
             |                         ^
          132|     let

       … while calling anonymous lambda

         at /home/ross/ExpidusOS/nixpkgs/lib/trivial.nix:128:30:

          127|   */
          128|   pipe = builtins.foldl' (x: f: f x);
             |                              ^
          129|

       … while calling anonymous lambda

         at /home/ross/ExpidusOS/nixpkgs/pkgs/top-level/release-attrpaths-superset.nix:151:20:

          150|           (builtins.mapAttrs
          151|             (name: value:
             |                    ^
          152|               if excluded-attrnames-at-any-depth.${name} or false then [] else

       … from call site

         at /home/ross/ExpidusOS/nixpkgs/pkgs/top-level/release-attrpaths-superset.nix:153:16:

          152|               if excluded-attrnames-at-any-depth.${name} or false then [] else
          153|               (justAttrNames (path ++ [name]) value)))
             |                ^
          154|           builtins.attrValues

       … while calling 'justAttrNames'

         at /home/ross/ExpidusOS/nixpkgs/pkgs/top-level/release-attrpaths-superset.nix:131:25:

          130|   #
          131|   justAttrNames = path: value:
             |                         ^
          132|     let

       … while calling anonymous lambda

         at /home/ross/ExpidusOS/nixpkgs/lib/trivial.nix:128:30:

          127|   */
          128|   pipe = builtins.foldl' (x: f: f x);
             |                              ^
          129|

       … while calling anonymous lambda

         at /home/ross/ExpidusOS/nixpkgs/pkgs/top-level/release-attrpaths-superset.nix:151:20:

          150|           (builtins.mapAttrs
          151|             (name: value:
             |                    ^
          152|               if excluded-attrnames-at-any-depth.${name} or false then [] else

       … from call site

         at /home/ross/ExpidusOS/nixpkgs/pkgs/top-level/release-attrpaths-superset.nix:153:16:

          152|               if excluded-attrnames-at-any-depth.${name} or false then [] else
          153|               (justAttrNames (path ++ [name]) value)))
             |                ^
          154|           builtins.attrValues

       … while calling 'justAttrNames'

         at /home/ross/ExpidusOS/nixpkgs/pkgs/top-level/release-attrpaths-superset.nix:131:25:

          130|   #
          131|   justAttrNames = path: value:
             |                         ^
          132|     let

       … while calling anonymous lambda

         at /home/ross/ExpidusOS/nixpkgs/lib/trivial.nix:128:30:

          127|   */
          128|   pipe = builtins.foldl' (x: f: f x);
             |                              ^
          129|

       … while calling anonymous lambda

         at /home/ross/ExpidusOS/nixpkgs/pkgs/top-level/release-attrpaths-superset.nix:151:20:

          150|           (builtins.mapAttrs
          151|             (name: value:
             |                    ^
          152|               if excluded-attrnames-at-any-depth.${name} or false then [] else

       … from call site

         at /home/ross/ExpidusOS/nixpkgs/pkgs/top-level/release-attrpaths-superset.nix:153:16:

          152|               if excluded-attrnames-at-any-depth.${name} or false then [] else
          153|               (justAttrNames (path ++ [name]) value)))
             |                ^
          154|           builtins.attrValues

       … while calling 'justAttrNames'

         at /home/ross/ExpidusOS/nixpkgs/pkgs/top-level/release-attrpaths-superset.nix:131:25:

          130|   #
          131|   justAttrNames = path: value:
             |                         ^
          132|     let

       … from call site

         at /home/ross/ExpidusOS/nixpkgs/pkgs/top-level/release-attrpaths-superset.nix:134:12:

          133|       attempt =
          134|         if lib.isDerivation value &&
             |            ^
          135|            # in some places we have *derivations* with jobsets as subattributes, ugh

       … while calling 'isDerivation'

         at /home/ross/ExpidusOS/nixpkgs/lib/attrsets.nix:1283:5:

         1282|   isDerivation =
         1283|     value: value.type or null == "derivation";
             |     ^
         1284|

       … while calling anonymous lambda

         at /home/ross/ExpidusOS/nixpkgs/pkgs/top-level/release-outpaths.nix:66:12:

           65|   tweak = lib.mapAttrs
           66|     (name: val:
             |            ^
           67|       if name == "recurseForDerivations" then true

       error: attribute '__bootPackages' missing

       at /home/ross/ExpidusOS/nixpkgs/pkgs/test/stdenv/default.nix:13:17:

           12|   earlyPkgs = stdenv.__bootPackages.stdenv.__bootPackages;
           13|   earlierPkgs = stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages;
             |                 ^
           14|   # use a early stdenv so when hacking on stdenv this test can be run quickly
```
