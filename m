From: "jelemux" <jelemux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/systemd.network.netdevs.<name>.wireguardPeers: `PublicKeyFile` not working
Date: Fri, 16 May 2025 21:29:30 +0000
Message-ID: <407735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407735
X-GitHub-Login: jelemux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

When setting `PublicKeyFile`, the build fails (see logs), despite it seemingly being a supported option (see https://github.com/NixOS/nixpkgs/blob/1750f3c1c89488e2ffdd47cab9d05454dddfb734/nixos/modules/system/boot/networkd.nix#L440 and https://www.mankier.com/5/systemd.netdev#%5BWireguardpeer%5D_Section_Options-PublicKeyFile)

### Steps to reproduce

1. Add `PublicKeyFile = "/some/file";`
2. Build config
3. tada 🎊

### Expected behaviour

the wireguard peer is configured as with the public key file; no errors

### Screenshots

_No response_

### Relevant log output
```console
trace: Systemd WireGuardPeer has extra fields [PublicKeyFile].
trace: Systemd WireGuardPeer has extra fields [PublicKeyFile].
error:
       … while calling anonymous lambda
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/attrsets.nix:1529:14:
         1528|         zipAttrsWith (
         1529|           n: values:
             |              ^
         1530|           let

       … while calling the 'head' builtin
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/attrsets.nix:1534:13:
         1533|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1534|             head values
             |             ^
         1535|           else

       … while calling anonymous lambda
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/attrsets.nix:1182:17:
         1181|         mapAttrs (
         1182|           name: value:
             |                 ^
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/attrsets.nix:1183:85:
         1182|           name: value:
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1184|         );

       … while calling anonymous lambda
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:273:71:
          272|           # For definitions that have an associated option
          273|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          274|

       … while evaluating the attribute 'value'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:992:7:
          991|     // {
          992|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
          993|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:1033:5:
         1032|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1033|     mergedValue =
             |     ^
         1034|       if isDefined then

       … while evaluating a branch condition
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:1034:7:
         1033|     mergedValue =
         1034|       if isDefined then
             |       ^
         1035|         if all (def: type.check def.value) defsFinal then

       … while evaluating the attribute 'values'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:1027:9:
         1026|       {
         1027|         values = defs''';
             |         ^
         1028|         inherit (defs'') highestPrio;

       … while evaluating a branch condition
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:1021:11:
         1020|           # Avoid sorting if we don't have to.
         1021|           if any (def: def.value._type or "" == "order") defs''.values then
             |           ^
         1022|             sortProperties defs''.values

       … while calling the 'any' builtin
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:1021:14:
         1020|           # Avoid sorting if we don't have to.
         1021|           if any (def: def.value._type or "" == "order") defs''.values then
             |              ^
         1022|             sortProperties defs''.values

       … while evaluating the attribute 'values'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:1136:7:
         1135|     {
         1136|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |       ^
         1137|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:1136:16:
         1135|     {
         1136|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |                ^
         1137|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:1007:17:
         1006|         # Process mkMerge and mkIf properties.
         1007|         defs' = concatMap (
             |                 ^
         1008|           m:

       … while calling anonymous lambda
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:1008:11:
         1007|         defs' = concatMap (
         1008|           m:
             |           ^
         1009|           map (value: {

       … while calling the 'map' builtin
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:1009:11:
         1008|           m:
         1009|           map (value: {
             |           ^
         1010|             inherit (m) file;

       … while evaluating definitions from `/nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/nixos/modules/system/activation/top-level.nix':

       … from call site
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:1012:81:
         1011|             inherit value;
         1012|           }) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                 ^
         1013|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:1093:5:
         1092|   dischargeProperties =
         1093|     def:
             |     ^
         1094|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:1094:5:
         1093|     def:
         1094|     if def._type or "" == "merge" then
             |     ^
         1095|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:732:23:
          731|               inherit (module) file;
          732|               inherit value;
             |                       ^
          733|             }

       … from call site
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/nixos/modules/system/activation/top-level.nix:87:7:
           86|     else
           87|       showWarnings config.warnings baseSystem;
             |       ^
           88|

       … while calling 'showWarnings'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/trivial.nix:962:28:
          961|
          962|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                            ^
          963|

       … from call site
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/trivial.nix:962:33:
          961|
          962|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                                 ^
          963|

       … while calling 'foldr'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/lists.nix:139:14:
          138|   foldr =
          139|     op: nul: list:
             |              ^
          140|     let

       … from call site
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/lists.nix:144:5:
          143|     in
          144|     fold' 0;
             |     ^
          145|

       … while calling 'fold''
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/lists.nix:142:15:
          141|       len = length list;
          142|       fold' = n: if n == len then nul else op (elemAt list n) (fold' (n + 1));
             |               ^
          143|     in

       … from call site
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/nixos/modules/system/activation/top-level.nix:62:16:
           61|   # makes it bootable. See `activatable-system.nix`.
           62|   baseSystem = pkgs.stdenvNoCC.mkDerivation (
             |                ^
           63|     {

       … while calling 'mkDerivation'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/pkgs/stdenv/generic/make-derivation.nix:64:5:
           63|   mkDerivation =
           64|     fnOrAttrs:
             |     ^
           65|     if builtins.isFunction fnOrAttrs then

       … while evaluating a branch condition
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/pkgs/stdenv/generic/make-derivation.nix:65:5:
           64|     fnOrAttrs:
           65|     if builtins.isFunction fnOrAttrs then
             |     ^
           66|       makeDerivationExtensible fnOrAttrs

       … while calling the 'isFunction' builtin
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/pkgs/stdenv/generic/make-derivation.nix:65:8:
           64|     fnOrAttrs:
           65|     if builtins.isFunction fnOrAttrs then
             |        ^
           66|       makeDerivationExtensible fnOrAttrs

       … in the right operand of the update (//) operator
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/nixos/modules/system/activation/top-level.nix:76:5:
           75|     }
           76|     // config.system.systemBuilderArgs
             |     ^
           77|   );

       … from call site
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/nixos/modules/system/activation/top-level.nix:76:8:
           75|     }
           76|     // config.system.systemBuilderArgs
             |        ^
           77|   );

       … while calling anonymous lambda
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/attrsets.nix:1182:17:
         1181|         mapAttrs (
         1182|           name: value:
             |                 ^
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/attrsets.nix:1183:85:
         1182|           name: value:
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1184|         );

       … while calling anonymous lambda
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:273:71:
          272|           # For definitions that have an associated option
          273|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          274|

       … while evaluating the attribute 'value'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:992:7:
          991|     // {
          992|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
          993|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.systemBuilderArgs':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:1033:5:
         1032|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1033|     mergedValue =
             |     ^
         1034|       if isDefined then

       … from call site
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:1036:11:
         1035|         if all (def: type.check def.value) defsFinal then
         1036|           type.merge loc defsFinal
             |           ^
         1037|         else

       … while calling 'merge'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/types.nix:653:18:
          652|           merge =
          653|             loc: defs:
             |                  ^
          654|             mapAttrs (n: v: v.value) (

       … while calling the 'mapAttrs' builtin
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/types.nix:654:13:
          653|             loc: defs:
          654|             mapAttrs (n: v: v.value) (
             |             ^
          655|               filterAttrs (n: v: v ? value) (

       … from call site
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/types.nix:655:15:
          654|             mapAttrs (n: v: v.value) (
          655|               filterAttrs (n: v: v ? value) (
             |               ^
          656|                 zipAttrsWith (name: defs: (mergeDefinitions (loc ++ [ name ]) elemType defs).optionalValue)

       … while calling 'filterAttrs'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/attrsets.nix:657:23:
          656|   */
          657|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                       ^
          658|

       … while calling the 'removeAttrs' builtin
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/attrsets.nix:657:28:
          656|   */
          657|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                            ^
          658|

       … while calling the 'filter' builtin
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/attrsets.nix:657:45:
          656|   */
          657|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                             ^
          658|

       … while calling anonymous lambda
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/attrsets.nix:657:53:
          656|   */
          657|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                                     ^
          658|

       … in the argument of the not operator
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/attrsets.nix:657:60:
          656|   */
          657|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                                            ^
          658|

       … from call site
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/attrsets.nix:657:60:
          656|   */
          657|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                                            ^
          658|

       … while calling anonymous lambda
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/types.nix:655:31:
          654|             mapAttrs (n: v: v.value) (
          655|               filterAttrs (n: v: v ? value) (
             |                               ^
          656|                 zipAttrsWith (name: defs: (mergeDefinitions (loc ++ [ name ]) elemType defs).optionalValue)

       … from call site
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/attrsets.nix:657:70:
          656|   */
          657|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                                                      ^
          658|

       … while calling anonymous lambda
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/types.nix:656:37:
          655|               filterAttrs (n: v: v ? value) (
          656|                 zipAttrsWith (name: defs: (mergeDefinitions (loc ++ [ name ]) elemType defs).optionalValue)
             |                                     ^
          657|                   # Push down position info.

       … while evaluating the attribute 'optionalValue'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:1050:5:
         1049|
         1050|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |     ^
         1051|   };

       … while evaluating a branch condition
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:1050:21:
         1049|
         1050|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |                     ^
         1051|   };

       (8 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/nixos/modules/system/activation/activatable-system.nix':

       … from call site
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:1012:81:
         1011|             inherit value;
         1012|           }) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                 ^
         1013|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:1093:5:
         1092|   dischargeProperties =
         1093|     def:
             |     ^
         1094|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:1094:5:
         1093|     def:
         1094|     if def._type or "" == "merge" then
             |     ^
         1095|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/types.nix:663:25:
          662|                         inherit (def) file;
          663|                         value = v;
             |                         ^
          664|                       }) def.value

       … while evaluating the attribute 'system.activationScripts.script'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/nixos/modules/system/activation/activation-script.nix:174:11:
          173|         // {
          174|           script = systemActivationScript set false;
             |           ^
          175|         };

       … from call site
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/nixos/modules/system/activation/activation-script.nix:174:20:
          173|         // {
          174|           script = systemActivationScript set false;
             |                    ^
          175|         };

       … while calling 'systemActivationScript'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/nixos/modules/system/activation/activation-script.nix:30:10:
           29|   systemActivationScript =
           30|     set: onlyDry:
             |          ^
           31|     let

       … from call site
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/nixos/modules/system/activation/activation-script.nix:71:9:
           70|
           71|       ${textClosureMap id (withDrySnippets) (attrNames withDrySnippets)}
             |         ^
           72|

       … while calling 'textClosureMap'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/strings-with-deps.nix:100:20:
           99|   textClosureMap =
          100|     f: predefined: names:
             |                    ^
          101|     concatStringsSep "\n" (map f (textClosureList predefined names));

       … while calling the 'concatStringsSep' builtin
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/strings-with-deps.nix:101:5:
          100|     f: predefined: names:
          101|     concatStringsSep "\n" (map f (textClosureList predefined names));
             |     ^
          102|

       … while calling 'id'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/trivial.nix:40:8:
           39|   */
           40|   id = x: x;
             |        ^
           41|

       … while evaluating the attribute 'text'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/nixos/modules/system/activation/activation-script.nix:17:7:
           16|     // {
           17|       text = ''
             |       ^
           18|         #### Activation script snippet ${a}:

       … from call site
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/nixos/modules/system/activation/activation-script.nix:20:11:
           19|         _localstatus=0
           20|         ${v.text}
             |           ^
           21|

       … while calling anonymous lambda
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/attrsets.nix:1182:17:
         1181|         mapAttrs (
         1182|           name: value:
             |                 ^
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/attrsets.nix:1183:85:
         1182|           name: value:
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1184|         );

       … while calling anonymous lambda
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:273:71:
          272|           # For definitions that have an associated option
          273|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          274|

       … while evaluating the attribute 'value'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:992:7:
          991|     // {
          992|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
          993|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.activationScripts.etc.text':

       (10 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/nixos/modules/system/etc/etc-activation.nix':

       … from call site
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:1012:81:
         1011|             inherit value;
         1012|           }) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                 ^
         1013|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:1093:5:
         1092|   dischargeProperties =
         1093|     def:
             |     ^
         1094|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:1094:5:
         1093|     def:
         1094|     if def._type or "" == "merge" then
             |     ^
         1095|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:732:23:
          731|               inherit (module) file;
          732|               inherit value;
             |                       ^
          733|             }

       … from call site
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/nixos/modules/system/etc/etc-activation.nix:18:9:
           17|         "groups"
           18|       ] config.system.build.etcActivationCommands;
             |         ^
           19|     }

       … while calling anonymous lambda
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/attrsets.nix:1529:14:
         1528|         zipAttrsWith (
         1529|           n: values:
             |              ^
         1530|           let

       … while calling the 'head' builtin
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/attrsets.nix:1534:13:
         1533|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1534|             head values
             |             ^
         1535|           else

       … while calling anonymous lambda
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/types.nix:699:23:
          698|               (
          699|                 name: defs:
             |                       ^
          700|                 let

       … while evaluating the attribute 'optionalValue.value'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:1050:5:
         1049|
         1050|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |     ^
         1051|   };

       (9 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/nixos/modules/system/etc/etc.nix':

       … from call site
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:1012:81:
         1011|             inherit value;
         1012|           }) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                 ^
         1013|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:1093:5:
         1092|   dischargeProperties =
         1093|     def:
             |     ^
         1094|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:1094:5:
         1093|     def:
         1094|     if def._type or "" == "merge" then
             |     ^
         1095|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/types.nix:712:21:
          711|                     inherit (def) file;
          712|                     value = v;
             |                     ^
          713|                   }) def.value

       … from call site
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/attrsets.nix:293:73:
          292|       len = length attrPath;
          293|       atDepth = n: if n == len then value else { ${elemAt attrPath n} = atDepth (n + 1); };
             |                                                                         ^
          294|     in

       … while calling 'atDepth'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/attrsets.nix:293:17:
          292|       len = length attrPath;
          293|       atDepth = n: if n == len then value else { ${elemAt attrPath n} = atDepth (n + 1); };
             |                 ^
          294|     in

       … while evaluating the attribute 'value'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:732:23:
          731|               inherit (module) file;
          732|               inherit value;
             |                       ^
          733|             }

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
         whose name attribute is located at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/pkgs/stdenv/generic/make-derivation.nix:396:13

       … while evaluating attribute 'buildCommand' of derivation 'etc'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/pkgs/build-support/trivial-builders/default.nix:76:17:
           75|         enableParallelBuilding = true;
           76|         inherit buildCommand name;
             |                 ^
           77|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … from call site
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/nixos/modules/system/etc/etc.nix:58:11:
           57|         mkdir -p "$out/etc"
           58|         ${lib.concatMapStringsSep "\n" (
             |           ^
           59|           etcEntry:

       … while calling 'concatMapStringsSep'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/strings.nix:231:13:
          230|   concatMapStringsSep =
          231|     sep: f: list:
             |             ^
          232|     concatStringsSep sep (map f list);

       … while calling the 'concatStringsSep' builtin
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/strings.nix:232:5:
          231|     sep: f: list:
          232|     concatStringsSep sep (map f list);
             |     ^
          233|

       … while calling anonymous lambda
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/nixos/modules/system/etc/etc.nix:59:11:
           58|         ${lib.concatMapStringsSep "\n" (
           59|           etcEntry:
             |           ^
           60|           lib.escapeShellArgs [

       … from call site
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/nixos/modules/system/etc/etc.nix:60:11:
           59|           etcEntry:
           60|           lib.escapeShellArgs [
             |           ^
           61|             "makeEtcEntry"

       … while calling 'concatMapStringsSep'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/strings.nix:231:13:
          230|   concatMapStringsSep =
          231|     sep: f: list:
             |             ^
          232|     concatStringsSep sep (map f list);

       … while calling the 'concatStringsSep' builtin
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/strings.nix:232:5:
          231|     sep: f: list:
          232|     concatStringsSep sep (map f list);
             |     ^
          233|

       … while calling 'escapeShellArg'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/strings.nix:1095:5:
         1094|   escapeShellArg =
         1095|     arg:
             |     ^
         1096|     let

       … while evaluating a branch condition
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/strings.nix:1099:5:
         1098|     in
         1099|     if match "[[:alnum:],._+:@%/-]+" string == null then
             |     ^
         1100|       "'${replaceStrings [ "'" ] [ "'\\''" ] string}'"

       … while calling the 'match' builtin
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/strings.nix:1099:8:
         1098|     in
         1099|     if match "[[:alnum:],._+:@%/-]+" string == null then
             |        ^
         1100|       "'${replaceStrings [ "'" ] [ "'\\''" ] string}'"

       … while evaluating the second argument passed to builtins.match

       … while calling the 'toString' builtin
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/strings.nix:1097:16:
         1096|     let
         1097|       string = toString arg;
             |                ^
         1098|     in

       … from call site
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/nixos/modules/system/etc/etc.nix:63:16:
           62|             # Force local source paths to be added to the store
           63|             "${etcEntry.source}"
             |                ^
           64|             etcEntry.target

       … while calling anonymous lambda
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/attrsets.nix:1182:17:
         1181|         mapAttrs (
         1182|           name: value:
             |                 ^
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/attrsets.nix:1183:85:
         1182|           name: value:
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1184|         );

       … while calling anonymous lambda
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:273:71:
          272|           # For definitions that have an associated option
          273|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          274|

       … while evaluating the attribute 'value'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:992:7:
          991|     // {
          992|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
          993|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `environment.etc."systemd/network/50-wg0.netdev".source':

       (10 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/nixos/modules/system/boot/networkd.nix':

       (6 duplicate frames omitted)

       … while evaluating derivation 'unit-50-wg0.netdev'
         whose name attribute is located at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/pkgs/stdenv/generic/make-derivation.nix:396:13

       … while evaluating attribute 'text' of derivation 'unit-50-wg0.netdev'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/nixos/lib/systemd-lib.nix:82:11:
           81|           # making the mv operation fail.
           82|           text = optionalString (unit.text != null) unit.text;
             |           ^
           83|           passAsFile = [ "text" ];

       … from call site
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/nixos/lib/systemd-lib.nix:82:18:
           81|           # making the mv operation fail.
           82|           text = optionalString (unit.text != null) unit.text;
             |                  ^
           83|           passAsFile = [ "text" ];

       … while calling 'optionalString'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/strings.nix:664:26:
          663|   */
          664|   optionalString = cond: string: if cond then string else "";
             |                          ^
          665|

       … while evaluating a branch condition
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/strings.nix:664:34:
          663|   */
          664|   optionalString = cond: string: if cond then string else "";
             |                                  ^
          665|

       … from call site
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/nixos/lib/systemd-lib.nix:82:34:
           81|           # making the mv operation fail.
           82|           text = optionalString (unit.text != null) unit.text;
             |                                  ^
           83|           passAsFile = [ "text" ];

       … while calling anonymous lambda
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/attrsets.nix:1182:17:
         1181|         mapAttrs (
         1182|           name: value:
             |                 ^
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/attrsets.nix:1183:85:
         1182|           name: value:
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1184|         );

       … while calling anonymous lambda
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:273:71:
          272|           # For definitions that have an associated option
          273|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          274|

       … while evaluating the attribute 'value'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:992:7:
          991|     // {
          992|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
          993|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `systemd.network.units."50-wg0.netdev".text':

       (15 duplicate frames omitted)

       … from call site
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/nixos/modules/system/boot/networkd.nix:3284:16:
         3283|         inherit (def) enable;
         3284|         text = f def;
             |                ^
         3285|       };

       … while calling 'netdevToUnit'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/nixos/lib/systemd-network-units.nix:30:5:
           29|   netdevToUnit =
           30|     def:
             |     ^
           31|     commonMatchText def

       … from call site
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/nixos/lib/systemd-network-units.nix:92:7:
           91|     ''
           92|     + flip concatMapStrings def.wireguardPeers (x: ''
             |       ^
           93|       [WireGuardPeer]

       … while calling 'flip'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/trivial.nix:306:11:
          305|   flip =
          306|     f: a: b:
             |           ^
          307|     f b a;

       … from call site
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/trivial.nix:307:5:
          306|     f: a: b:
          307|     f b a;
             |     ^
          308|

       … while calling 'concatMapStrings'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/strings.nix:94:25:
           93|   */
           94|   concatMapStrings = f: list: concatStrings (map f list);
             |                         ^
           95|

       … while calling the 'concatStringsSep' builtin
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/strings.nix:94:31:
           93|   */
           94|   concatMapStrings = f: list: concatStrings (map f list);
             |                               ^
           95|

       … while calling anonymous lambda
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/nixos/lib/systemd-network-units.nix:92:49:
           91|     ''
           92|     + flip concatMapStrings def.wireguardPeers (x: ''
             |                                                 ^
           93|       [WireGuardPeer]

       … from call site
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/nixos/lib/systemd-network-units.nix:94:9:
           93|       [WireGuardPeer]
           94|       ${attrsToSection x}
             |         ^
           95|     '')

       … while calling 'attrsToSection'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/nixos/lib/systemd-lib.nix:340:5:
          339|   attrsToSection =
          340|     as:
             |     ^
          341|     concatStrings (

       … while calling the 'concatStringsSep' builtin
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/nixos/lib/systemd-lib.nix:341:5:
          340|     as:
          341|     concatStrings (
             |     ^
          342|       concatLists (

       … while calling the 'concatLists' builtin
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/nixos/lib/systemd-lib.nix:342:7:
          341|     concatStrings (
          342|       concatLists (
             |       ^
          343|         mapAttrsToList (

       … from call site
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/nixos/lib/systemd-lib.nix:343:9:
          342|       concatLists (
          343|         mapAttrsToList (
             |         ^
          344|           name: value:

       … while calling 'mapAttrsToList'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/attrsets.nix:1079:23:
         1078|   */
         1079|   mapAttrsToList = f: attrs: map (name: f name attrs.${name}) (attrNames attrs);
             |                       ^
         1080|

       … while calling the 'map' builtin
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/attrsets.nix:1079:30:
         1078|   */
         1079|   mapAttrsToList = f: attrs: map (name: f name attrs.${name}) (attrNames attrs);
             |                              ^
         1080|

       … while calling the 'attrNames' builtin
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/attrsets.nix:1079:64:
         1078|   */
         1079|   mapAttrsToList = f: attrs: map (name: f name attrs.${name}) (attrNames attrs);
             |                                                                ^
         1080|

       … while calling anonymous lambda
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/types.nix:601:18:
          600|             loc: defs:
          601|             map (x: x.value) (
             |                  ^
          602|               filter (x: x ? value) (

       … while evaluating the attribute 'value'
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:1050:41:
         1049|
         1050|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |                                         ^
         1051|   };

       … while calling the 'throw' builtin
         at /nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source/lib/modules.nix:1041:11:
         1040|           in
         1041|           throw "A definition for option `${showOption loc}' is not of type `${type.description}'. Definition values:${showDefs allInvalid}"
             |           ^
         1042|       else

       error: A definition for option `systemd.network.netdevs."50-wg0".wireguardPeers."[definition 1-entry 1]"' is not of type `attribute set of (systemd option)'. Definition values:
       - In `/nix/store/5k04qwk8yx4ybp46q8h8yrh5p85r5ks5-source/boxes/palstix/modules/wireguard.nix':
           {
             AllowedIPs = [
               "10.0.0.2"
             ];
             PublicKeyFile = "/some/file";
           ...
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.90, NixOS, 24.11 (Vicuna), 24.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `/nix/store/bff2fzm59w7r57wnq7mlg045g4pa67v1-source`

### Notify maintainers

@SigmaSquadron @datafoo sorry, I was unable to find `meta.maintainers`

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/407735
