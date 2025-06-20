From: "Al2Klimov" <Al2Klimov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: efivar
Date: Fri, 20 Jun 2025 21:11:25 +0000
Message-ID: <388309.c2992916228@nixpkgs.nixlore.dev>
In-Reply-To: <388309@nixpkgs.nixlore.dev>
References: <388309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388309#issuecomment-2992916228
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's see why it's there at all...
```
[root@nixos:~/nixpkgs/Nix86/nixos]# git log -1
commit 9ba04bda9249d5d5e5238303c9755de5a49a79c5 (HEAD -> nixos-25.05, origin/nixos-25.05)
Merge: dec2b0e70124 7c621f2c54cf
Author: Aleksana <alexander.huang.y@gmail.com>
Date:   Wed Jun 18 23:08:40 2025 +0800

    [Backport release-25.05] linuxPackages.rtl8852bu: unstable-2024-05-25 -> unstable-2025-05-18; unbreak (#416025)

[root@nixos:~/nixpkgs/Nix86/nixos]# git diff -U1
diff --git a/pkgs/by-name/ef/efivar/package.nix b/pkgs/by-name/ef/efivar/package.nix
index 40a964bfc72c..9b1f5f67f249 100644
--- a/pkgs/by-name/ef/efivar/package.nix
+++ b/pkgs/by-name/ef/efivar/package.nix
@@ -49,2 +49,3 @@ stdenv.mkDerivation rec {
     license = licenses.lgpl21Only;
+    broken = stdenv.hostPlatform.is32bit;
   };

[root@nixos:~/nixpkgs/Nix86/nixos]# cat modules/installer/cd-dvd/installation-cd-minimal-i686.nix
# This module defines a small NixOS installation CD.  It does not
# contain any graphical stuff.                                                                 

{ lib, ... }:                                
                                               
{
  imports = [                       
    ../../profiles/minimal.nix
    ./installation-cd-base.nix
  ];

  documentation.man.enable = lib.mkOverride 500 true;

  # Although we don't really need HTML documentation in the minimal installer,
  # not including it may cause annoying cache misses in the case of the NixOS manual.
  documentation.doc.enable = lib.mkOverride 500 true;

  fonts.fontconfig.enable = lib.mkOverride 500 false;

  isoImage.edition = lib.mkOverride 500 "minimal";

  nixpkgs.hostPlatform.system = "i686-linux";
}

[root@nixos:~/nixpkgs/Nix86/nixos]# nix-build -A config.system.build.isoImage -I nixos-config=modules/installer/cd-dvd/installation-cd-minimal-i686.nix --cores 1 default.nix
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nixos-minimal-25.05pre-git-i686-linux.iso'
         whose name attribute is located at /root/nixpkgs/Nix86/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'sources' of derivation 'nixos-minimal-25.05pre-git-i686-linux.iso'
         at /root/nixpkgs/Nix86/nixos/lib/make-iso9660-image.nix:99:3:
           98|
           99|   sources = map (x: x.source) contents;
             |   ^
          100|   targets = map (x: x.target) contents;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/root/nixpkgs/Nix86/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `system.systemBuilderArgs':

       … while evaluating definitions from `/root/nixpkgs/Nix86/nixos/modules/system/activation/activatable-system.nix':

       … while evaluating the option `system.activationScripts.etc.text':

       … while evaluating definitions from `/root/nixpkgs/Nix86/nixos/modules/system/etc/etc-activation.nix':

       … while evaluating definitions from `/root/nixpkgs/Nix86/nixos/modules/system/etc/etc.nix':

       … while evaluating the option `environment.etc.dbus-1.source':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘efivar-39’ in /root/nixpkgs/Nix86/pkgs/by-name/ef/efivar/package.nix:46 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.

[root@nixos:~/nixpkgs/Nix86/nixos]# nix-build -A config.system.build.isoImage -I nixos-config=modules/installer/cd-dvd/installation-cd-minimal-i686.nix --cores 1 --show-trace default.nix
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nixos-minimal-25.05pre-git-i686-linux.iso'
         whose name attribute is located at /root/nixpkgs/Nix86/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'sources' of derivation 'nixos-minimal-25.05pre-git-i686-linux.iso'
         at /root/nixpkgs/Nix86/nixos/lib/make-iso9660-image.nix:99:3:
           98|
           99|   sources = map (x: x.source) contents;
             |   ^
          100|   targets = map (x: x.target) contents;

       … while evaluating list element at index 4

       … while calling anonymous lambda
         at /root/nixpkgs/Nix86/nixos/lib/make-iso9660-image.nix:99:18:
           98|
           99|   sources = map (x: x.source) contents;
             |                  ^
          100|   targets = map (x: x.target) contents;

       … while evaluating the attribute 'source'
         at /root/nixpkgs/Nix86/nixos/modules/installer/cd-dvd/iso-image.nix:941:11:
          940|         {
          941|           source = pkgs.writeText "isolinux.cfg" isolinuxCfg;
             |           ^
          942|           target = "/isolinux/isolinux.cfg";

       … from call site
         at /root/nixpkgs/Nix86/nixos/modules/installer/cd-dvd/iso-image.nix:941:20:
          940|         {
          941|           source = pkgs.writeText "isolinux.cfg" isolinuxCfg;
             |                    ^
          942|           target = "/isolinux/isolinux.cfg";

       … while calling 'writeText'
         at /root/nixpkgs/Nix86/pkgs/build-support/trivial-builders/default.nix:170:11:
          169|   writeText =
          170|     name: text:
             |           ^
          171|     # TODO: To fully deprecate, replace the assertion with `lib.isString` and remove the warning

       … in the condition of the assert statement
         at /root/nixpkgs/Nix86/pkgs/build-support/trivial-builders/default.nix:172:5:
          171|     # TODO: To fully deprecate, replace the assertion with `lib.isString` and remove the warning
          172|     assert lib.assertMsg (lib.strings.isConvertibleWithToString text)
             |     ^
          173|       ''pkgs.writeText ${lib.strings.escapeNixString name}: The second argument should be a string, but it's a ${builtins.typeOf text} instead.'';

       … from call site
         at /root/nixpkgs/Nix86/pkgs/build-support/trivial-builders/default.nix:172:12:
          171|     # TODO: To fully deprecate, replace the assertion with `lib.isString` and remove the warning
          172|     assert lib.assertMsg (lib.strings.isConvertibleWithToString text)
             |            ^
          173|       ''pkgs.writeText ${lib.strings.escapeNixString name}: The second argument should be a string, but it's a ${builtins.typeOf text} instead.'';

       … while calling 'assertMsg'
         at /root/nixpkgs/Nix86/lib/asserts.nix:50:21:
           49|   # TODO(Profpatsch): add tests that check stderr
           50|   assertMsg = pred: msg: pred || builtins.throw msg;
             |                     ^
           51|

       … in the left operand of the OR (||) operator
         at /root/nixpkgs/Nix86/lib/asserts.nix:50:31:
           49|   # TODO(Profpatsch): add tests that check stderr
           50|   assertMsg = pred: msg: pred || builtins.throw msg;
             |                               ^
           51|

       … from call site
         at /root/nixpkgs/Nix86/pkgs/build-support/trivial-builders/default.nix:172:27:
          171|     # TODO: To fully deprecate, replace the assertion with `lib.isString` and remove the warning
          172|     assert lib.assertMsg (lib.strings.isConvertibleWithToString text)
             |                           ^
          173|       ''pkgs.writeText ${lib.strings.escapeNixString name}: The second argument should be a string, but it's a ${builtins.typeOf text} instead.'';

       … while calling anonymous lambda
         at /root/nixpkgs/Nix86/lib/strings.nix:2509:5:
         2508|     in
         2509|     x: isStringLike x || elem (typeOf x) types || (isList x && lib.all isConvertibleWithToString x);
             |     ^
         2510|

       … in the left operand of the OR (||) operator
         at /root/nixpkgs/Nix86/lib/strings.nix:2509:48:
         2508|     in
         2509|     x: isStringLike x || elem (typeOf x) types || (isList x && lib.all isConvertibleWithToString x);
             |                                                ^
         2510|

       … in the left operand of the OR (||) operator
         at /root/nixpkgs/Nix86/lib/strings.nix:2509:23:
         2508|     in
         2509|     x: isStringLike x || elem (typeOf x) types || (isList x && lib.all isConvertibleWithToString x);
             |                       ^
         2510|

       … from call site
         at /root/nixpkgs/Nix86/lib/strings.nix:2509:8:
         2508|     in
         2509|     x: isStringLike x || elem (typeOf x) types || (isList x && lib.all isConvertibleWithToString x);
             |        ^
         2510|

       … while calling 'isStringLike'
         at /root/nixpkgs/Nix86/lib/strings.nix:2529:18:
         2528|   */
         2529|   isStringLike = x: isString x || isPath x || x ? outPath || x ? __toString;
             |                  ^
         2530|

       … in the left operand of the OR (||) operator
         at /root/nixpkgs/Nix86/lib/strings.nix:2529:59:
         2528|   */
         2529|   isStringLike = x: isString x || isPath x || x ? outPath || x ? __toString;
             |                                                           ^
         2530|

       … in the left operand of the OR (||) operator
         at /root/nixpkgs/Nix86/lib/strings.nix:2529:44:
         2528|   */
         2529|   isStringLike = x: isString x || isPath x || x ? outPath || x ? __toString;
             |                                            ^
         2530|

       … in the left operand of the OR (||) operator
         at /root/nixpkgs/Nix86/lib/strings.nix:2529:32:
         2528|   */
         2529|   isStringLike = x: isString x || isPath x || x ? outPath || x ? __toString;
             |                                ^
         2530|

       … while calling the 'isString' builtin
         at /root/nixpkgs/Nix86/lib/strings.nix:2529:21:
         2528|   */
         2529|   isStringLike = x: isString x || isPath x || x ? outPath || x ? __toString;
             |                     ^
         2530|

       … while calling the 'concatStringsSep' builtin
         at /root/nixpkgs/Nix86/nixos/modules/installer/cd-dvd/iso-image.nix:214:17:
          213|
          214|   isolinuxCfg = lib.concatStringsSep "\n" (
             |                 ^
          215|     [ baseIsolinuxCfg ] ++ lib.optional config.boot.loader.grub.memtest86.enable isolinuxMemtest86Entry

       … from call site
         at /root/nixpkgs/Nix86/nixos/modules/installer/cd-dvd/iso-image.nix:184:7:
          183|
          184|     ${menuBuilderIsolinux { label = "boot"; }}
             |       ^
          185|

       … while calling 'menuBuilderIsolinux'
         at /root/nixpkgs/Nix86/nixos/modules/installer/cd-dvd/iso-image.nix:146:5:
          145|   menuBuilderIsolinux =
          146|     {
             |     ^
          147|       cfg ? config,

       … from call site
         at /root/nixpkgs/Nix86/nixos/modules/installer/cd-dvd/iso-image.nix:152:9:
          151|     ''
          152|       ${lib.optionalString cfg.isoImage.showConfiguration ''
             |         ^
          153|         LABEL ${label}

       … while calling 'optionalString'
         at /root/nixpkgs/Nix86/lib/strings.nix:701:26:
          700|   */
          701|   optionalString = cond: string: if cond then string else "";
             |                          ^
          702|

       … from call site
         at /root/nixpkgs/Nix86/nixos/modules/installer/cd-dvd/iso-image.nix:158:23:
          157|         LINUX /boot/${cfg.boot.kernelPackages.kernel + "/" + cfg.system.boot.loader.kernelFile}
          158|         APPEND init=${cfg.system.build.toplevel}/init ${toString cfg.boot.kernelParams} ${toString params}
             |                       ^
          159|         INITRD /boot/${cfg.system.build.initialRamdisk + "/" + cfg.system.boot.loader.initrdFile}

       … while calling anonymous lambda
         at /root/nixpkgs/Nix86/lib/attrsets.nix:1529:14:
         1528|         zipAttrsWith (
         1529|           n: values:
             |              ^
         1530|           let

       … while calling the 'head' builtin
         at /root/nixpkgs/Nix86/lib/attrsets.nix:1534:13:
         1533|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1534|             head values
             |             ^
         1535|           else

       … while calling anonymous lambda
         at /root/nixpkgs/Nix86/lib/attrsets.nix:1182:17:
         1181|         mapAttrs (
         1182|           name: value:
             |                 ^
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /root/nixpkgs/Nix86/lib/attrsets.nix:1183:85:
         1182|           name: value:
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1184|         );

       … while calling anonymous lambda
         at /root/nixpkgs/Nix86/lib/modules.nix:273:71:
          272|           # For definitions that have an associated option
          273|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          274|

       … while evaluating the attribute 'value'
         at /root/nixpkgs/Nix86/lib/modules.nix:1084:7:
         1083|     // {
         1084|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1085|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating the attribute 'mergedValue'
         at /root/nixpkgs/Nix86/lib/modules.nix:1131:5:
         1130|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1131|     mergedValue =
             |     ^
         1132|       if isDefined then

       … while evaluating a branch condition
         at /root/nixpkgs/Nix86/lib/modules.nix:1132:7:
         1131|     mergedValue =
         1132|       if isDefined then
             |       ^
         1133|         if all (def: type.check def.value) defsFinal then

       … while evaluating the attribute 'values'
         at /root/nixpkgs/Nix86/lib/modules.nix:1125:9:
         1124|       {
         1125|         values = defs''';
             |         ^
         1126|         inherit (defs'') highestPrio;

       … while evaluating a branch condition
         at /root/nixpkgs/Nix86/lib/modules.nix:1119:11:
         1118|           # Avoid sorting if we don't have to.
         1119|           if any (def: def.value._type or "" == "order") defs''.values then
             |           ^
         1120|             sortProperties defs''.values

       … while calling the 'any' builtin
         at /root/nixpkgs/Nix86/lib/modules.nix:1119:14:
         1118|           # Avoid sorting if we don't have to.
         1119|           if any (def: def.value._type or "" == "order") defs''.values then
             |              ^
         1120|             sortProperties defs''.values

       … while evaluating the attribute 'values'
         at /root/nixpkgs/Nix86/lib/modules.nix:1252:7:
         1251|     {
         1252|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |       ^
         1253|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /root/nixpkgs/Nix86/lib/modules.nix:1252:16:
         1251|     {
         1252|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |                ^
         1253|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /root/nixpkgs/Nix86/lib/modules.nix:1099:17:
         1098|         # Process mkMerge and mkIf properties.
         1099|         defs' = concatMap (
             |                 ^
         1100|           m:

       … while calling anonymous lambda
         at /root/nixpkgs/Nix86/lib/modules.nix:1100:11:
         1099|         defs' = concatMap (
         1100|           m:
             |           ^
         1101|           map (

       … while calling the 'map' builtin
         at /root/nixpkgs/Nix86/lib/modules.nix:1101:11:
         1100|           m:
         1101|           map (
             |           ^
         1102|             value:

       … while evaluating definitions from `/root/nixpkgs/Nix86/nixos/modules/system/activation/top-level.nix':

       … from call site
         at /root/nixpkgs/Nix86/lib/modules.nix:1110:80:
         1109|               }
         1110|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1111|         ) defs;

       … while calling 'dischargeProperties'
         at /root/nixpkgs/Nix86/lib/modules.nix:1203:5:
         1202|   dischargeProperties =
         1203|     def:
             |     ^
         1204|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /root/nixpkgs/Nix86/lib/modules.nix:1204:5:
         1203|     def:
         1204|     if def._type or "" == "merge" then
             |     ^
         1205|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /root/nixpkgs/Nix86/lib/modules.nix:770:21:
          769|             inherit (module) file;
          770|             inherit value;
             |                     ^
          771|           }) module.config

       … from call site
         at /root/nixpkgs/Nix86/nixos/modules/system/activation/top-level.nix:80:26:
           79|   # Handle assertions and warnings
           80|   baseSystemAssertWarn = lib.asserts.checkAssertWarn config.assertions config.warnings baseSystem;
             |                          ^
           81|

       … while calling 'checkAssertWarn'
         at /root/nixpkgs/Nix86/lib/asserts.nix:193:27:
          192|   checkAssertWarn =
          193|     assertions: warnings: val:
             |                           ^
          194|     let

       … from call site
         at /root/nixpkgs/Nix86/lib/asserts.nix:200:7:
          199|     else
          200|       showWarnings warnings val;
             |       ^
          201|

       … while calling 'showWarnings'
         at /root/nixpkgs/Nix86/lib/trivial.nix:962:28:
          961|
          962|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                            ^
          963|

       … from call site
         at /root/nixpkgs/Nix86/lib/trivial.nix:962:33:
          961|
          962|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                                 ^
          963|

       … while calling 'foldr'
         at /root/nixpkgs/Nix86/lib/lists.nix:139:14:
          138|   foldr =
          139|     op: nul: list:
             |              ^
          140|     let

       … from call site
         at /root/nixpkgs/Nix86/lib/lists.nix:144:5:
          143|     in
          144|     fold' 0;
             |     ^
          145|

       … while calling 'fold''
         at /root/nixpkgs/Nix86/lib/lists.nix:142:15:
          141|       len = length list;
          142|       fold' = n: if n == len then nul else op (elemAt list n) (fold' (n + 1));
             |               ^
          143|     in

       … from call site
         at /root/nixpkgs/Nix86/nixos/modules/system/activation/top-level.nix:62:16:
           61|   # makes it bootable. See `activatable-system.nix`.
           62|   baseSystem = pkgs.stdenvNoCC.mkDerivation (
             |                ^
           63|     {

       … while calling 'mkDerivation'
         at /root/nixpkgs/Nix86/pkgs/stdenv/generic/make-derivation.nix:65:5:
           64|   mkDerivation =
           65|     fnOrAttrs:
             |     ^
           66|     if builtins.isFunction fnOrAttrs then

       … while evaluating a branch condition
         at /root/nixpkgs/Nix86/pkgs/stdenv/generic/make-derivation.nix:66:5:
           65|     fnOrAttrs:
           66|     if builtins.isFunction fnOrAttrs then
             |     ^
           67|       makeDerivationExtensible fnOrAttrs

       … while calling the 'isFunction' builtin
         at /root/nixpkgs/Nix86/pkgs/stdenv/generic/make-derivation.nix:66:8:
           65|     fnOrAttrs:
           66|     if builtins.isFunction fnOrAttrs then
             |        ^
           67|       makeDerivationExtensible fnOrAttrs

       … in the right operand of the update (//) operator
         at /root/nixpkgs/Nix86/nixos/modules/system/activation/top-level.nix:76:5:
           75|     }
           76|     // config.system.systemBuilderArgs
             |     ^
           77|   );

       … from call site
         at /root/nixpkgs/Nix86/nixos/modules/system/activation/top-level.nix:76:8:
           75|     }
           76|     // config.system.systemBuilderArgs
             |        ^
           77|   );

       … while calling anonymous lambda
         at /root/nixpkgs/Nix86/lib/attrsets.nix:1182:17:
         1181|         mapAttrs (
         1182|           name: value:
             |                 ^
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /root/nixpkgs/Nix86/lib/attrsets.nix:1183:85:
         1182|           name: value:
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1184|         );

       … while calling anonymous lambda
         at /root/nixpkgs/Nix86/lib/modules.nix:273:71:
          272|           # For definitions that have an associated option
          273|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          274|

       … while evaluating the attribute 'value'
         at /root/nixpkgs/Nix86/lib/modules.nix:1084:7:
         1083|     // {
         1084|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1085|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.systemBuilderArgs':

       … while evaluating the attribute 'mergedValue'
         at /root/nixpkgs/Nix86/lib/modules.nix:1131:5:
         1130|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1131|     mergedValue =
             |     ^
         1132|       if isDefined then

       … from call site
         at /root/nixpkgs/Nix86/lib/modules.nix:1134:11:
         1133|         if all (def: type.check def.value) defsFinal then
         1134|           type.merge loc defsFinal
             |           ^
         1135|         else

       … while calling anonymous lambda
         at /root/nixpkgs/Nix86/lib/types.nix:831:22:
          830|                 # Non-lazy merge Function
          831|                 loc: defs:
             |                      ^
          832|                 mapAttrs (n: v: v.value) (

       … while calling the 'mapAttrs' builtin
         at /root/nixpkgs/Nix86/lib/types.nix:832:17:
          831|                 loc: defs:
          832|                 mapAttrs (n: v: v.value) (
             |                 ^
          833|                   filterAttrs (n: v: v ? value) (

       … from call site
         at /root/nixpkgs/Nix86/lib/types.nix:833:19:
          832|                 mapAttrs (n: v: v.value) (
          833|                   filterAttrs (n: v: v ? value) (
             |                   ^
          834|                     zipAttrsWith (name: defs: (mergeDefinitions (loc ++ [ name ]) elemType (defs)).optionalValue)

       … while calling 'filterAttrs'
         at /root/nixpkgs/Nix86/lib/attrsets.nix:657:23:
          656|   */
          657|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                       ^
          658|

       … while calling the 'removeAttrs' builtin
         at /root/nixpkgs/Nix86/lib/attrsets.nix:657:28:
          656|   */
          657|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                            ^
          658|

       … while calling the 'filter' builtin
         at /root/nixpkgs/Nix86/lib/attrsets.nix:657:45:
          656|   */
          657|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                             ^
          658|

       … while calling anonymous lambda
         at /root/nixpkgs/Nix86/lib/attrsets.nix:657:53:
          656|   */
          657|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                                     ^
          658|

       … in the argument of the not operator
         at /root/nixpkgs/Nix86/lib/attrsets.nix:657:60:
          656|   */
          657|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                                            ^
          658|

       … from call site
         at /root/nixpkgs/Nix86/lib/attrsets.nix:657:60:
          656|   */
          657|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                                            ^
          658|

       … while calling anonymous lambda
         at /root/nixpkgs/Nix86/lib/types.nix:833:35:
          832|                 mapAttrs (n: v: v.value) (
          833|                   filterAttrs (n: v: v ? value) (
             |                                   ^
          834|                     zipAttrsWith (name: defs: (mergeDefinitions (loc ++ [ name ]) elemType (defs)).optionalValue)

       … from call site
         at /root/nixpkgs/Nix86/lib/attrsets.nix:657:70:
          656|   */
          657|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                                                      ^
          658|

       … while calling anonymous lambda
         at /root/nixpkgs/Nix86/lib/types.nix:834:41:
          833|                   filterAttrs (n: v: v ? value) (
          834|                     zipAttrsWith (name: defs: (mergeDefinitions (loc ++ [ name ]) elemType (defs)).optionalValue)
             |                                         ^
          835|                       # Push down position info.

       … while evaluating the attribute 'optionalValue'
         at /root/nixpkgs/Nix86/lib/modules.nix:1148:5:
         1147|
         1148|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |     ^
         1149|   };

       … while evaluating a branch condition
         at /root/nixpkgs/Nix86/lib/modules.nix:1148:21:
         1147|
         1148|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |                     ^
         1149|   };

       (8 duplicate frames omitted)

       … while evaluating definitions from `/root/nixpkgs/Nix86/nixos/modules/system/activation/activatable-system.nix':

       … from call site
         at /root/nixpkgs/Nix86/lib/modules.nix:1110:80:
         1109|               }
         1110|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1111|         ) defs;

       … while calling 'dischargeProperties'
         at /root/nixpkgs/Nix86/lib/modules.nix:1203:5:
         1202|   dischargeProperties =
         1203|     def:
             |     ^
         1204|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /root/nixpkgs/Nix86/lib/modules.nix:1204:5:
         1203|     def:
         1204|     if def._type or "" == "merge" then
             |     ^
         1205|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /root/nixpkgs/Nix86/lib/types.nix:774:15:
          773|               inherit (def) file;
          774|               value = v;
             |               ^
          775|             }) def.value

       … while evaluating the attribute 'system.activationScripts.script'
         at /root/nixpkgs/Nix86/nixos/modules/system/activation/activation-script.nix:174:11:
          173|         // {
          174|           script = systemActivationScript set false;
             |           ^
          175|         };

       … from call site
         at /root/nixpkgs/Nix86/nixos/modules/system/activation/activation-script.nix:174:20:
          173|         // {
          174|           script = systemActivationScript set false;
             |                    ^
          175|         };

       … while calling 'systemActivationScript'
         at /root/nixpkgs/Nix86/nixos/modules/system/activation/activation-script.nix:30:10:
           29|   systemActivationScript =
           30|     set: onlyDry:
             |          ^
           31|     let

       … from call site
         at /root/nixpkgs/Nix86/nixos/modules/system/activation/activation-script.nix:71:9:
           70|
           71|       ${textClosureMap id (withDrySnippets) (attrNames withDrySnippets)}
             |         ^
           72|

       … while calling 'textClosureMap'
         at /root/nixpkgs/Nix86/lib/strings-with-deps.nix:168:20:
          167|   textClosureMap =
          168|     f: predefined: names:
             |                    ^
          169|     concatStringsSep "\n" (map f (textClosureList predefined names));

       … while calling the 'concatStringsSep' builtin
         at /root/nixpkgs/Nix86/lib/strings-with-deps.nix:169:5:
          168|     f: predefined: names:
          169|     concatStringsSep "\n" (map f (textClosureList predefined names));
             |     ^
          170|

       … while calling 'id'
         at /root/nixpkgs/Nix86/lib/trivial.nix:40:8:
           39|   */
           40|   id = x: x;
             |        ^
           41|

       … while evaluating the attribute 'text'
         at /root/nixpkgs/Nix86/nixos/modules/system/activation/activation-script.nix:17:7:
           16|     // {
           17|       text = ''
             |       ^
           18|         #### Activation script snippet ${a}:

       … from call site
         at /root/nixpkgs/Nix86/nixos/modules/system/activation/activation-script.nix:20:11:
           19|         _localstatus=0
           20|         ${v.text}
             |           ^
           21|

       … while calling anonymous lambda
         at /root/nixpkgs/Nix86/lib/attrsets.nix:1182:17:
         1181|         mapAttrs (
         1182|           name: value:
             |                 ^
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /root/nixpkgs/Nix86/lib/attrsets.nix:1183:85:
         1182|           name: value:
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1184|         );

       … while calling anonymous lambda
         at /root/nixpkgs/Nix86/lib/modules.nix:273:71:
          272|           # For definitions that have an associated option
          273|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          274|

       … while evaluating the attribute 'value'
         at /root/nixpkgs/Nix86/lib/modules.nix:1084:7:
         1083|     // {
         1084|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1085|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.activationScripts.etc.text':

       (10 duplicate frames omitted)

       … while evaluating definitions from `/root/nixpkgs/Nix86/nixos/modules/system/etc/etc-activation.nix':

       … from call site
         at /root/nixpkgs/Nix86/lib/modules.nix:1110:80:
         1109|               }
         1110|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1111|         ) defs;

       … while calling 'dischargeProperties'
         at /root/nixpkgs/Nix86/lib/modules.nix:1203:5:
         1202|   dischargeProperties =
         1203|     def:
             |     ^
         1204|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /root/nixpkgs/Nix86/lib/modules.nix:1204:5:
         1203|     def:
         1204|     if def._type or "" == "merge" then
             |     ^
         1205|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /root/nixpkgs/Nix86/lib/modules.nix:770:21:
          769|             inherit (module) file;
          770|             inherit value;
             |                     ^
          771|           }) module.config

       … from call site
         at /root/nixpkgs/Nix86/nixos/modules/system/etc/etc-activation.nix:19:9:
           18|         "specialfs"
           19|       ] config.system.build.etcActivationCommands;
             |         ^
           20|     }

       … while calling anonymous lambda
         at /root/nixpkgs/Nix86/lib/attrsets.nix:1529:14:
         1528|         zipAttrsWith (
         1529|           n: values:
             |              ^
         1530|           let

       … while calling the 'head' builtin
         at /root/nixpkgs/Nix86/lib/attrsets.nix:1534:13:
         1533|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1534|             head values
             |             ^
         1535|           else

       … while calling anonymous lambda
         at /root/nixpkgs/Nix86/lib/types.nix:818:27:
          817|                   (
          818|                     name: defs:
             |                           ^
          819|                     let

       … while evaluating the attribute 'optionalValue.value'
         at /root/nixpkgs/Nix86/lib/modules.nix:1148:5:
         1147|
         1148|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |     ^
         1149|   };

       (9 duplicate frames omitted)

       … while evaluating definitions from `/root/nixpkgs/Nix86/nixos/modules/system/etc/etc.nix':

       … from call site
         at /root/nixpkgs/Nix86/lib/modules.nix:1110:80:
         1109|               }
         1110|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1111|         ) defs;

       … while calling 'dischargeProperties'
         at /root/nixpkgs/Nix86/lib/modules.nix:1203:5:
         1202|   dischargeProperties =
         1203|     def:
             |     ^
         1204|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /root/nixpkgs/Nix86/lib/modules.nix:1204:5:
         1203|     def:
         1204|     if def._type or "" == "merge" then
             |     ^
         1205|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /root/nixpkgs/Nix86/lib/types.nix:774:15:
          773|               inherit (def) file;
          774|               value = v;
             |               ^
          775|             }) def.value

       … from call site
         at /root/nixpkgs/Nix86/lib/attrsets.nix:293:73:
          292|       len = length attrPath;
          293|       atDepth = n: if n == len then value else { ${elemAt attrPath n} = atDepth (n + 1); };
             |                                                                         ^
          294|     in

       … while calling 'atDepth'
         at /root/nixpkgs/Nix86/lib/attrsets.nix:293:17:
          292|       len = length attrPath;
          293|       atDepth = n: if n == len then value else { ${elemAt attrPath n} = atDepth (n + 1); };
             |                 ^
          294|     in

       … while evaluating the attribute 'value'
         at /root/nixpkgs/Nix86/lib/modules.nix:770:21:
          769|             inherit (module) file;
          770|             inherit value;
             |                     ^
          771|           }) module.config

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'etc'
         whose name attribute is located at /root/nixpkgs/Nix86/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'buildCommand' of derivation 'etc'
         at /root/nixpkgs/Nix86/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … from call site
         at /root/nixpkgs/Nix86/nixos/modules/system/etc/etc.nix:56:11:
           55|         mkdir -p "$out/etc"
           56|         ${lib.concatMapStringsSep "\n" (
             |           ^
           57|           etcEntry:

       … while calling 'concatMapStringsSep'
         at /root/nixpkgs/Nix86/lib/strings.nix:231:13:
          230|   concatMapStringsSep =
          231|     sep: f: list:
             |             ^
          232|     concatStringsSep sep (map f list);

       … while calling the 'concatStringsSep' builtin
         at /root/nixpkgs/Nix86/lib/strings.nix:232:5:
          231|     sep: f: list:
          232|     concatStringsSep sep (map f list);
             |     ^
          233|

       … while calling anonymous lambda
         at /root/nixpkgs/Nix86/nixos/modules/system/etc/etc.nix:57:11:
           56|         ${lib.concatMapStringsSep "\n" (
           57|           etcEntry:
             |           ^
           58|           lib.escapeShellArgs [

       … from call site
         at /root/nixpkgs/Nix86/nixos/modules/system/etc/etc.nix:58:11:
           57|           etcEntry:
           58|           lib.escapeShellArgs [
             |           ^
           59|             "makeEtcEntry"

       … while calling 'concatMapStringsSep'
         at /root/nixpkgs/Nix86/lib/strings.nix:231:13:
          230|   concatMapStringsSep =
          231|     sep: f: list:
             |             ^
          232|     concatStringsSep sep (map f list);

       … while calling the 'concatStringsSep' builtin
         at /root/nixpkgs/Nix86/lib/strings.nix:232:5:
          231|     sep: f: list:
          232|     concatStringsSep sep (map f list);
             |     ^
          233|

       … while calling 'escapeShellArg'
         at /root/nixpkgs/Nix86/lib/strings.nix:1136:5:
         1135|   escapeShellArg =
         1136|     arg:
             |     ^
         1137|     let

       … while evaluating a branch condition
         at /root/nixpkgs/Nix86/lib/strings.nix:1140:5:
         1139|     in
         1140|     if match "[[:alnum:],._+:@%/-]+" string == null then
             |     ^
         1141|       "'${replaceStrings [ "'" ] [ "'\\''" ] string}'"

       … while calling the 'match' builtin
         at /root/nixpkgs/Nix86/lib/strings.nix:1140:8:
         1139|     in
         1140|     if match "[[:alnum:],._+:@%/-]+" string == null then
             |        ^
         1141|       "'${replaceStrings [ "'" ] [ "'\\''" ] string}'"

       … while evaluating the second argument passed to builtins.match

       … while calling the 'toString' builtin
         at /root/nixpkgs/Nix86/lib/strings.nix:1138:16:
         1137|     let
         1138|       string = toString arg;
             |                ^
         1139|     in

       … from call site
         at /root/nixpkgs/Nix86/nixos/modules/system/etc/etc.nix:61:16:
           60|             # Force local source paths to be added to the store
           61|             "${etcEntry.source}"
             |                ^
           62|             etcEntry.target

       … while calling anonymous lambda
         at /root/nixpkgs/Nix86/lib/attrsets.nix:1182:17:
         1181|         mapAttrs (
         1182|           name: value:
             |                 ^
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /root/nixpkgs/Nix86/lib/attrsets.nix:1183:85:
         1182|           name: value:
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1184|         );

       … while calling anonymous lambda
         at /root/nixpkgs/Nix86/lib/modules.nix:273:71:
          272|           # For definitions that have an associated option
          273|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          274|

       … while evaluating the attribute 'value'
         at /root/nixpkgs/Nix86/lib/modules.nix:1084:7:
         1083|     // {
         1084|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1085|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `environment.etc.dbus-1.source':

       … while evaluating the attribute 'mergedValue'
         at /root/nixpkgs/Nix86/lib/modules.nix:1131:5:
         1130|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1131|     mergedValue =
             |     ^
         1132|       if isDefined then

       … while evaluating a branch condition
         at /root/nixpkgs/Nix86/lib/modules.nix:1133:9:
         1132|       if isDefined then
         1133|         if all (def: type.check def.value) defsFinal then
             |         ^
         1134|           type.merge loc defsFinal

       … while calling the 'all' builtin
         at /root/nixpkgs/Nix86/lib/modules.nix:1133:12:
         1132|       if isDefined then
         1133|         if all (def: type.check def.value) defsFinal then
             |            ^
         1134|           type.merge loc defsFinal

       … while calling anonymous lambda
         at /root/nixpkgs/Nix86/lib/modules.nix:1133:17:
         1132|       if isDefined then
         1133|         if all (def: type.check def.value) defsFinal then
             |                 ^
         1134|           type.merge loc defsFinal

       … from call site
         at /root/nixpkgs/Nix86/lib/modules.nix:1133:22:
         1132|       if isDefined then
         1133|         if all (def: type.check def.value) defsFinal then
             |                      ^
         1134|           type.merge loc defsFinal

       … while calling 'check'
         at /root/nixpkgs/Nix86/lib/types.nix:679:15:
          678|             check =
          679|               x:
             |               ^
          680|               let

       … in the right operand of the AND (&&) operator
         at /root/nixpkgs/Nix86/lib/types.nix:696:15:
          695|               && (inStore == null || inStore == isInStore)
          696|               && (absolute == null || absolute == isAbsolute);
             |               ^
          697|           };

       … in the right operand of the OR (||) operator
         at /root/nixpkgs/Nix86/lib/types.nix:696:36:
          695|               && (inStore == null || inStore == isInStore)
          696|               && (absolute == null || absolute == isAbsolute);
             |                                    ^
          697|           };

       … while calling the 'substring' builtin
         at /root/nixpkgs/Nix86/lib/types.nix:689:30:
          688|                 );
          689|                 isAbsolute = builtins.substring 0 1 (toString x) == "/";
             |                              ^
          690|                 isExpectedType = (

       … while calling the 'toString' builtin
         at /root/nixpkgs/Nix86/lib/types.nix:689:54:
          688|                 );
          689|                 isAbsolute = builtins.substring 0 1 (toString x) == "/";
             |                                                      ^
          690|                 isExpectedType = (

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'dbus-1'
         whose name attribute is located at /root/nixpkgs/Nix86/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'serviceDirectories' of derivation 'dbus-1'
         at /root/nixpkgs/Nix86/pkgs/development/libraries/dbus/make-dbus-conf.nix:19:13:
           18|   {
           19|     inherit serviceDirectories suidHelper apparmor;
             |             ^
           20|     preferLocalBuild = true;

       … while calling anonymous lambda
         at /root/nixpkgs/Nix86/lib/types.nix:710:18:
          709|             loc: defs:
          710|             map (x: x.value) (
             |                  ^
          711|               filter (x: x ? value) (

       … while evaluating the attribute 'value'
         at /root/nixpkgs/Nix86/lib/modules.nix:1148:41:
         1147|
         1148|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |                                         ^
         1149|   };

       (11 duplicate frames omitted)

       … while evaluating derivation 'system-path'
         whose name attribute is located at /root/nixpkgs/Nix86/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'passAsFile' of derivation 'system-path'
         at /root/nixpkgs/Nix86/pkgs/build-support/trivial-builders/default.nix:81:9:
           80|         inherit buildCommand name;
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);
             |         ^
           82|       }

       … while evaluating the attribute 'passAsFile'
         at /root/nixpkgs/Nix86/pkgs/build-support/buildenv/default.nix:113:9:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |         ^
          114|       }

       … while evaluating a branch condition
         at /root/nixpkgs/Nix86/pkgs/build-support/buildenv/default.nix:113:22:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                      ^
          114|       }

       … in the argument of the not operator
         at /root/nixpkgs/Nix86/pkgs/build-support/buildenv/default.nix:113:52:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                                                    ^
          114|       }

       … while calling the 'lessThan' builtin
         at /root/nixpkgs/Nix86/pkgs/build-support/buildenv/default.nix:113:52:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                                                    ^
          114|       }

       … while calling the 'stringLength' builtin
         at /root/nixpkgs/Nix86/pkgs/build-support/buildenv/default.nix:113:25:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                         ^
          114|       }

       … while calling the 'toJSON' builtin
         at /root/nixpkgs/Nix86/pkgs/build-support/buildenv/default.nix:108:16:
          107|           ;
          108|         pkgs = builtins.toJSON chosenOutputs;
             |                ^
          109|         extraPathsFrom = lib.optional includeClosures (writeClosure pathsForClosure);

       … while evaluating list element at index 3

       … while evaluating attribute 'paths'
         at /root/nixpkgs/Nix86/pkgs/build-support/buildenv/default.nix:68:7:
           67|     chosenOutputs = map (drv: {
           68|       paths =
             |       ^
           69|         # First add the usual output(s): respect if user has chosen explicitly,

       … while evaluating list element at index 0
         at /root/nixpkgs/Nix86/pkgs/build-support/buildenv/default.nix:68:7:
           67|     chosenOutputs = map (drv: {
           68|       paths =
             |       ^
           69|         # First add the usual output(s): respect if user has chosen explicitly,

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'efibootmgr-18'
         whose name attribute is located at /root/nixpkgs/Nix86/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'buildInputs' of derivation 'efibootmgr-18'
         at /root/nixpkgs/Nix86/pkgs/stdenv/generic/make-derivation.nix:535:13:
          534|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          535|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          536|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

       … in the condition of the assert statement
         at /root/nixpkgs/Nix86/lib/customisation.nix:401:15:
          400|             outPath =
          401|               assert condition;
             |               ^
          402|               drv.${outputName}.outPath;

       … while evaluating the attribute 'handled'
         at /root/nixpkgs/Nix86/pkgs/stdenv/generic/check-meta.nix:643:9:
          642|         # or, alternatively, just output a warning message.
          643|         handled = (
             |         ^
          644|           if valid == "yes" then

       … from call site
         at /root/nixpkgs/Nix86/pkgs/stdenv/generic/check-meta.nix:647:14:
          646|           else if valid == "no" then
          647|             (handleEvalIssue { inherit meta attrs; } { inherit (validity) reason errormsg; })
             |              ^
          648|           else if valid == "warn" then

       … while calling 'handleEvalIssue'
         at /root/nixpkgs/Nix86/pkgs/stdenv/generic/check-meta.nix:291:5:
          290|     { meta, attrs }:
          291|     {
             |     ^
          292|       reason,

       … while calling the 'throw' builtin
         at /root/nixpkgs/Nix86/pkgs/stdenv/generic/check-meta.nix:308:5:
          307|     in
          308|     handler msg;
             |     ^
          309|

       error: Package ‘efivar-39’ in /root/nixpkgs/Nix86/pkgs/by-name/ef/efivar/package.nix:46 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.

[root@nixos:~/nixpkgs/Nix86/nixos]#
```
