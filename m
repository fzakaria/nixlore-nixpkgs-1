From: "Nichtigott" <Nichtigott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: autosubsync
Date: Sun, 22 Jun 2025 09:50:06 +0000
Message-ID: <418949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418949
X-GitHub-Login: Nichtigott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

autosubsync requires the dependency future-1.0.0, but future-1.0.0 is no longer supported by Python 3.13. When building my flake, I encounter the error: error: future-1.0.0 not supported for interpreter python3.13. Currently, I bypass this by commenting out autosubsync in the configuration.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
building the system configuration...
error:
       … while calling anonymous lambda
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/attrsets.nix:1529:14:
         1528|         zipAttrsWith (
         1529|           n: values:
             |              ^
         1530|           let

       … while calling the 'head' builtin
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/attrsets.nix:1534:13:
         1533|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1534|             head values
             |             ^
         1535|           else

       … while calling anonymous lambda
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/attrsets.nix:1182:17:
         1181|         mapAttrs (
         1182|           name: value:
             |                 ^
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/attrsets.nix:1183:85:
         1182|           name: value:
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1184|         );

       … while calling anonymous lambda
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:274:71:
          273|           # For definitions that have an associated option
          274|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          275|

       … while evaluating the attribute 'value'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1086:7:
         1085|     // {
         1086|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1087|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1133:5:
         1132|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1133|     mergedValue =
             |     ^
         1134|       if isDefined then

       … while evaluating a branch condition
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1134:7:
         1133|     mergedValue =
         1134|       if isDefined then
             |       ^
         1135|         if all (def: type.check def.value) defsFinal then

       … while evaluating the attribute 'values'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1127:9:
         1126|       {
         1127|         values = defs''';
             |         ^
         1128|         inherit (defs'') highestPrio;

       … while evaluating a branch condition
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1121:11:
         1120|           # Avoid sorting if we don't have to.
         1121|           if any (def: def.value._type or "" == "order") defs''.values then
             |           ^
         1122|             sortProperties defs''.values

       … while calling the 'any' builtin
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1121:14:
         1120|           # Avoid sorting if we don't have to.
         1121|           if any (def: def.value._type or "" == "order") defs''.values then
             |              ^
         1122|             sortProperties defs''.values

       … while evaluating the attribute 'values'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1254:7:
         1253|     {
         1254|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else []) defs;
             |       ^
         1255|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1254:16:
         1253|     {
         1254|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else []) defs;
             |                ^
         1255|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1101:17:
         1100|         # Process mkMerge and mkIf properties.
         1101|         defs' = concatMap (
             |                 ^
         1102|           m:

       … while calling anonymous lambda
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1102:11:
         1101|         defs' = concatMap (
         1102|           m:
             |           ^
         1103|           map (

       … while calling the 'map' builtin
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1103:11:
         1102|           m:
         1103|           map (
             |           ^
         1104|             value:

       … while evaluating definitions from `/nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/nixos/modules/system/activation/top-level.nix':

       … from call site
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1112:80:
         1111|               }
         1112|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1113|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1205:5:
         1204|   dischargeProperties =
         1205|     def:
             |     ^
         1206|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1206:5:
         1205|     def:
         1206|     if def._type or "" == "merge" then
             |     ^
         1207|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:772:21:
          771|             inherit (module) file;
          772|             inherit value;
             |                     ^
          773|           }) module.config

       … from call site
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/nixos/modules/system/activation/top-level.nix:80:26:
           79|   # Handle assertions and warnings
           80|   baseSystemAssertWarn = lib.asserts.checkAssertWarn config.assertions config.warnings baseSystem;
             |                          ^
           81|

       … while calling 'checkAssertWarn'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/asserts.nix:193:27:
          192|   checkAssertWarn =
          193|     assertions: warnings: val:
             |                           ^
          194|     let

       … from call site
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/asserts.nix:200:7:
          199|     else
          200|       showWarnings warnings val;
             |       ^
          201|

       … while calling 'showWarnings'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/trivial.nix:962:28:
          961|
          962|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                            ^
          963|

       … from call site
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/trivial.nix:962:33:
          961|
          962|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                                 ^
          963|

       … while calling 'foldr'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/lists.nix:139:14:
          138|   foldr =
          139|     op: nul: list:
             |              ^
          140|     let

       … from call site
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/lists.nix:144:5:
          143|     in
          144|     fold' 0;
             |     ^
          145|

       … while calling 'fold''
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/lists.nix:142:15:
          141|       len = length list;
          142|       fold' = n: if n == len then nul else op (elemAt list n) (fold' (n + 1));
             |               ^
          143|     in

       … while evaluating a branch condition
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/lists.nix:142:18:
          141|       len = length list;
          142|       fold' = n: if n == len then nul else op (elemAt list n) (fold' (n + 1));
             |                  ^
          143|     in

       … while calling the 'length' builtin
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/lists.nix:141:13:
          140|     let
          141|       len = length list;
             |             ^
          142|       fold' = n: if n == len then nul else op (elemAt list n) (fold' (n + 1));

       … from call site
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/nixos/modules/system/activation/top-level.nix:80:72:
           79|   # Handle assertions and warnings
           80|   baseSystemAssertWarn = lib.asserts.checkAssertWarn config.assertions config.warnings baseSystem;
             |                                                                        ^
           81|

       … while calling anonymous lambda
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/attrsets.nix:1182:17:
         1181|         mapAttrs (
         1182|           name: value:
             |                 ^
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/attrsets.nix:1183:85:
         1182|           name: value:
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1184|         );

       … while calling anonymous lambda
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:274:71:
          273|           # For definitions that have an associated option
          274|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          275|

       … while evaluating the attribute 'value'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1086:7:
         1085|     // {
         1086|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1087|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `warnings':

       (10 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/nixos/modules/system/boot/systemd.nix':

       … from call site
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1112:80:
         1111|               }
         1112|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1113|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1205:5:
         1204|   dischargeProperties =
         1205|     def:
             |     ^
         1206|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1206:5:
         1205|     def:
         1206|     if def._type or "" == "merge" then
             |     ^
         1207|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:772:21:
          771|             inherit (module) file;
          772|             inherit value;
             |                     ^
          773|           }) module.config

       … while calling the 'concatLists' builtin
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/nixos/modules/system/boot/systemd.nix:533:7:
          532|       in
          533|       concatLists (
             |       ^
          534|         mapAttrsToList (

       … while calling anonymous lambda
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/nixos/modules/system/boot/systemd.nix:535:17:
          534|         mapAttrsToList (
          535|           name: service:
             |                 ^
          536|           let

       … while calling the 'concatLists' builtin
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/nixos/modules/system/boot/systemd.nix:541:11:
          540|           in
          541|           concatLists [
             |           ^
          542|             (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))

       … from call site
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/nixos/modules/system/boot/systemd.nix:542:14:
          541|           concatLists [
          542|             (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))
             |              ^
          543|               "Service '${name}.service' with 'Type=oneshot' cannot have 'Restart=always' or 'Restart=on-success'"

       … while calling 'optional'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/lists.nix:777:20:
          776|   */
          777|   optional = cond: elem: if cond then [ elem ] else [ ];
             |                    ^
          778|

       … while evaluating a branch condition
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/lists.nix:777:26:
          776|   */
          777|   optional = cond: elem: if cond then [ elem ] else [ ];
             |                          ^
          778|

       … in the left operand of the AND (&&) operator
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/nixos/modules/system/boot/systemd.nix:542:42:
          541|           concatLists [
          542|             (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))
             |                                          ^
          543|               "Service '${name}.service' with 'Type=oneshot' cannot have 'Restart=always' or 'Restart=on-success'"

       … from call site
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/nixos/modules/system/boot/systemd.nix:537:20:
          536|           let
          537|             type = service.serviceConfig.Type or "";
             |                    ^
          538|             restart = service.serviceConfig.Restart or "no";

       … while calling anonymous lambda
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/attrsets.nix:1182:17:
         1181|         mapAttrs (
         1182|           name: value:
             |                 ^
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/attrsets.nix:1183:85:
         1182|           name: value:
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1184|         );

       … while calling anonymous lambda
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:274:71:
          273|           # For definitions that have an associated option
          274|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          275|

       … while evaluating the attribute 'value'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1086:7:
         1085|     // {
         1086|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1087|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `systemd.services.home-manager-nich.serviceConfig':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1133:5:
         1132|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1133|     mergedValue =
             |     ^
         1134|       if isDefined then

       … from call site
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1136:11:
         1135|         if all (def: type.check def.value) defsFinal then
         1136|           type.merge loc defsFinal
             |           ^
         1137|         else

       … while calling anonymous lambda
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/types.nix:831:22:
          830|                 # Non-lazy merge Function
          831|                 loc: defs:
             |                      ^
          832|                 mapAttrs (n: v: v.value) (

       … while calling the 'mapAttrs' builtin
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/types.nix:832:17:
          831|                 loc: defs:
          832|                 mapAttrs (n: v: v.value) (
             |                 ^
          833|                   filterAttrs (n: v: v ? value) (

       … from call site
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/types.nix:833:19:
          832|                 mapAttrs (n: v: v.value) (
          833|                   filterAttrs (n: v: v ? value) (
             |                   ^
          834|                     zipAttrsWith (name: defs: (mergeDefinitions (loc ++ [ name ]) elemType (defs)).optionalValue)

       … while calling 'filterAttrs'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/attrsets.nix:657:23:
          656|   */
          657|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                       ^
          658|

       … while calling the 'removeAttrs' builtin
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/attrsets.nix:657:28:
          656|   */
          657|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                            ^
          658|

       … while calling the 'filter' builtin
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/attrsets.nix:657:45:
          656|   */
          657|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                             ^
          658|

       … while calling anonymous lambda
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/attrsets.nix:657:53:
          656|   */
          657|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                                     ^
          658|

       … in the argument of the not operator
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/attrsets.nix:657:60:
          656|   */
          657|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                                            ^
          658|

       … from call site
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/attrsets.nix:657:60:
          656|   */
          657|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                                            ^
          658|

       … while calling anonymous lambda
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/types.nix:833:35:
          832|                 mapAttrs (n: v: v.value) (
          833|                   filterAttrs (n: v: v ? value) (
             |                                   ^
          834|                     zipAttrsWith (name: defs: (mergeDefinitions (loc ++ [ name ]) elemType (defs)).optionalValue)

       … from call site
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/attrsets.nix:657:70:
          656|   */
          657|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                                                                      ^
          658|

       … while calling anonymous lambda
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/types.nix:834:41:
          833|                   filterAttrs (n: v: v ? value) (
          834|                     zipAttrsWith (name: defs: (mergeDefinitions (loc ++ [ name ]) elemType (defs)).optionalValue)
             |                                         ^
          835|                       # Push down position info.

       … while evaluating the attribute 'optionalValue'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1150:5:
         1149|
         1150|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |     ^
         1151|   };

       … while evaluating a branch condition
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1150:21:
         1149|
         1150|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |                     ^
         1151|   };

       (8 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/88v9fgr8bvv58xisf3104qa2w4m735wa-source/nixos':

       … from call site
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1112:80:
         1111|               }
         1112|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1113|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1205:5:
         1204|   dischargeProperties =
         1205|     def:
             |     ^
         1206|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1206:5:
         1205|     def:
         1206|     if def._type or "" == "merge" then
             |     ^
         1207|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/types.nix:774:15:
          773|               inherit (def) file;
          774|               value = v;
             |               ^
          775|             }) def.value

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

       … while evaluating derivation 'home-manager-generation'
         whose name attribute is located at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/pkgs/stdenv/generic/make-derivation.nix:468:13

       … while evaluating attribute 'buildCommand' of derivation 'home-manager-generation'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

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

       … while evaluating derivation 'home-manager-files'
         whose name attribute is located at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/pkgs/stdenv/generic/make-derivation.nix:468:13

       … while evaluating attribute 'buildCommand' of derivation 'home-manager-files'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … while calling the 'concatStringsSep' builtin
         at /nix/store/88v9fgr8bvv58xisf3104qa2w4m735wa-source/modules/files.nix:357:13:
          356|           ''
          357|           + lib.concatStrings (
             |             ^
          358|             lib.mapAttrsToList (n: v: ''

       … while calling anonymous lambda
         at /nix/store/88v9fgr8bvv58xisf3104qa2w4m735wa-source/modules/files.nix:358:36:
          357|           + lib.concatStrings (
          358|             lib.mapAttrsToList (n: v: ''
             |                                    ^
          359|               insertFile ${

       … from call site
         at /nix/store/88v9fgr8bvv58xisf3104qa2w4m735wa-source/modules/files.nix:360:17:
          359|               insertFile ${
          360|                 lib.escapeShellArgs [
             |                 ^
          361|                   (sourceStorePath v)

       … while calling 'concatMapStringsSep'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/strings.nix:231:13:
          230|   concatMapStringsSep =
          231|     sep: f: list:
             |             ^
          232|     concatStringsSep sep (map f list);

       … while calling the 'concatStringsSep' builtin
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/strings.nix:232:5:
          231|     sep: f: list:
          232|     concatStringsSep sep (map f list);
             |     ^
          233|

       … while calling 'escapeShellArg'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/strings.nix:1171:5:
         1170|   escapeShellArg =
         1171|     arg:
             |     ^
         1172|     let

       … while evaluating a branch condition
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/strings.nix:1175:5:
         1174|     in
         1175|     if match "[[:alnum:],._+:@%/-]+" string == null then
             |     ^
         1176|       "'${replaceString "'" "'\\''" string}'"

       … while calling the 'match' builtin
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/strings.nix:1175:8:
         1174|     in
         1175|     if match "[[:alnum:],._+:@%/-]+" string == null then
             |        ^
         1176|       "'${replaceString "'" "'\\''" string}'"

       … while evaluating the second argument passed to builtins.match

       … while calling the 'toString' builtin
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/strings.nix:1173:16:
         1172|     let
         1173|       string = toString arg;
             |                ^
         1174|     in

       … from call site
         at /nix/store/88v9fgr8bvv58xisf3104qa2w4m735wa-source/modules/files.nix:361:20:
          360|                 lib.escapeShellArgs [
          361|                   (sourceStorePath v)
             |                    ^
          362|                   v.target

       … while calling 'sourceStorePath'
         at /nix/store/88v9fgr8bvv58xisf3104qa2w4m735wa-source/modules/files.nix:20:5:
           19|   sourceStorePath =
           20|     file:
             |     ^
           21|     let

       … while evaluating a branch condition
         at /nix/store/88v9fgr8bvv58xisf3104qa2w4m735wa-source/modules/files.nix:25:5:
           24|     in
           25|     if builtins.hasContext sourcePath then
             |     ^
           26|       file.source

       … while calling the 'hasContext' builtin
         at /nix/store/88v9fgr8bvv58xisf3104qa2w4m735wa-source/modules/files.nix:25:8:
           24|     in
           25|     if builtins.hasContext sourcePath then
             |        ^
           26|       file.source

       … while evaluating the argument passed to builtins.hasContext

       … while calling the 'toString' builtin
         at /nix/store/88v9fgr8bvv58xisf3104qa2w4m735wa-source/modules/files.nix:22:20:
           21|     let
           22|       sourcePath = toString file.source;
             |                    ^
           23|       sourceName = config.lib.strings.storeFileName (baseNameOf sourcePath);

       … from call site
         at /nix/store/88v9fgr8bvv58xisf3104qa2w4m735wa-source/modules/files.nix:22:29:
           21|     let
           22|       sourcePath = toString file.source;
             |                             ^
           23|       sourceName = config.lib.strings.storeFileName (baseNameOf sourcePath);

       … while calling anonymous lambda
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/attrsets.nix:1182:17:
         1181|         mapAttrs (
         1182|           name: value:
             |                 ^
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/attrsets.nix:1183:85:
         1182|           name: value:
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1184|         );

       … while calling anonymous lambda
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:274:71:
          273|           # For definitions that have an associated option
          274|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          275|

       … while evaluating the attribute 'value'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1086:7:
         1085|     // {
         1086|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1087|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `home-manager.users.nich.home.file."/home/nich/.config/fontconfig/conf.d/10-hm-fonts.conf".source':

       (10 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/88v9fgr8bvv58xisf3104qa2w4m735wa-source/modules/files.nix':

       … from call site
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1112:80:
         1111|               }
         1112|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1113|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1205:5:
         1204|   dischargeProperties =
         1205|     def:
             |     ^
         1206|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1209:7:
         1208|     else if def._type or "" == "if" then
         1209|       if isBool def.condition then
             |       ^
         1210|         if def.condition then dischargeProperties def.content else [ ]

       … while calling the 'isBool' builtin
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1209:10:
         1208|     else if def._type or "" == "if" then
         1209|       if isBool def.condition then
             |          ^
         1210|         if def.condition then dischargeProperties def.content else [ ]

       … while evaluating the attribute 'condition'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1365:13:
         1364|     _type = "if";
         1365|     inherit condition content;
             |             ^
         1366|   };

       … from call site
         at /nix/store/88v9fgr8bvv58xisf3104qa2w4m735wa-source/modules/lib/file-type.nix:145:28:
          144|             target = mkDefault name;
          145|             source = mkIf (config.text != null) (
             |                            ^
          146|               mkDefault (

       … while calling anonymous lambda
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/attrsets.nix:1182:17:
         1181|         mapAttrs (
         1182|           name: value:
             |                 ^
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/attrsets.nix:1183:85:
         1182|           name: value:
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1184|         );

       … while calling anonymous lambda
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:274:71:
          273|           # For definitions that have an associated option
          274|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          275|

       … while evaluating the attribute 'value'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1086:7:
         1085|     // {
         1086|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1087|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `home-manager.users.nich.home.file."/home/nich/.config/fontconfig/conf.d/10-hm-fonts.conf".text':

       (10 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/88v9fgr8bvv58xisf3104qa2w4m735wa-source/modules/misc/xdg.nix':

       … from call site
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1112:80:
         1111|               }
         1112|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1113|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1205:5:
         1204|   dischargeProperties =
         1205|     def:
             |     ^
         1206|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1206:5:
         1205|     def:
         1206|     if def._type or "" == "merge" then
             |     ^
         1207|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:772:21:
          771|             inherit (module) file;
          772|             inherit value;
             |                     ^
          773|           }) module.config

       … from call site
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:772:21:
          771|             inherit (module) file;
          772|             inherit value;
             |                     ^
          773|           }) module.config

       … while calling anonymous lambda
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/attrsets.nix:1182:17:
         1181|         mapAttrs (
         1182|           name: value:
             |                 ^
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/attrsets.nix:1183:85:
         1182|           name: value:
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1184|         );

       … while calling anonymous lambda
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:274:71:
          273|           # For definitions that have an associated option
          274|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          275|

       … while evaluating the attribute 'value'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1086:7:
         1085|     // {
         1086|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1087|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `home-manager.users.nich.xdg.configFile."fontconfig/conf.d/10-hm-fonts.conf".text':

       (10 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/88v9fgr8bvv58xisf3104qa2w4m735wa-source/modules/misc/fontconfig.nix':

       … from call site
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1112:80:
         1111|               }
         1112|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1113|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1205:5:
         1204|   dischargeProperties =
         1205|     def:
             |     ^
         1206|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:1206:5:
         1205|     def:
         1206|     if def._type or "" == "merge" then
             |     ^
         1207|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/modules.nix:772:21:
          771|             inherit (module) file;
          772|             inherit value;
             |                     ^
          773|           }) module.config

       … from call site
         at /nix/store/88v9fgr8bvv58xisf3104qa2w4m735wa-source/modules/misc/fontconfig.nix:143:53:
          142|       {
          143|         "fontconfig/conf.d/10-hm-fonts.conf".text = mkFontconfigConf ''
             |                                                     ^
          144|           <description>Add fonts in the Nix user profile</description>

       … while calling 'mkFontconfigConf'
         at /nix/store/88v9fgr8bvv58xisf3104qa2w4m735wa-source/modules/misc/fontconfig.nix:131:28:
          130|       let
          131|         mkFontconfigConf = conf: ''
             |                            ^
          132|           <?xml version='1.0'?>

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

       … while evaluating derivation 'home-manager-path'
         whose name attribute is located at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/pkgs/stdenv/generic/make-derivation.nix:468:13

       … while evaluating attribute 'passAsFile' of derivation 'home-manager-path'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/pkgs/build-support/trivial-builders/default.nix:81:9:
           80|         inherit buildCommand name;
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);
             |         ^
           82|       }

       … while evaluating the attribute 'passAsFile'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/pkgs/build-support/buildenv/default.nix:113:9:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |         ^
          114|       }

       … while evaluating a branch condition
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/pkgs/build-support/buildenv/default.nix:113:22:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                      ^
          114|       }

       … in the argument of the not operator
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/pkgs/build-support/buildenv/default.nix:113:52:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                                                    ^
          114|       }

       … while calling the 'lessThan' builtin
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/pkgs/build-support/buildenv/default.nix:113:52:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                                                    ^
          114|       }

       … while calling the 'stringLength' builtin
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/pkgs/build-support/buildenv/default.nix:113:25:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                         ^
          114|       }

       … while calling the 'toJSON' builtin
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/pkgs/build-support/buildenv/default.nix:108:16:
          107|           ;
          108|         pkgs = builtins.toJSON chosenOutputs;
             |                ^
          109|         extraPathsFrom = lib.optional includeClosures (writeClosure pathsForClosure);

       … while evaluating list element at index 15

       … while evaluating attribute 'paths'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/pkgs/build-support/buildenv/default.nix:68:7:
           67|     chosenOutputs = map (drv: {
           68|       paths =
             |       ^
           69|         # First add the usual output(s): respect if user has chosen explicitly,

       … while evaluating list element at index 0
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/pkgs/build-support/buildenv/default.nix:68:7:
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

       … while evaluating derivation 'mpv-with-scripts-0.40.0'
         whose name attribute is located at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/pkgs/stdenv/generic/make-derivation.nix:468:13

       … while evaluating attribute 'buildCommand' of derivation 'mpv-with-scripts-0.40.0'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … from call site
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/pkgs/applications/video/mpv/wrapper.nix:46:29:
           45|       # used to wrap $out/Applications/mpv.app/Contents/MacOS/mpv as well.
           46|       mostMakeWrapperArgs = lib.strings.escapeShellArgs (
             |                             ^
           47|         [

       … while calling 'concatMapStringsSep'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/strings.nix:231:13:
          230|   concatMapStringsSep =
          231|     sep: f: list:
             |             ^
          232|     concatStringsSep sep (map f list);

       … while calling the 'concatStringsSep' builtin
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/strings.nix:232:5:
          231|     sep: f: list:
          232|     concatStringsSep sep (map f list);
             |     ^
          233|

       … while calling the 'map' builtin
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/strings.nix:232:27:
          231|     sep: f: list:
          232|     concatStringsSep sep (map f list);
             |                           ^
          233|

       … from call site
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/pkgs/applications/video/mpv/wrapper.nix:71:13:
           70|         ]
           71|         ++ (lib.lists.flatten (
             |             ^
           72|           map

       … while calling 'flatten'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/lists.nix:437:13:
          436|   */
          437|   flatten = x: if isList x then concatMap (y: flatten y) x else [ x ];
             |             ^
          438|

       … while calling the 'concatMap' builtin
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/lists.nix:437:33:
          436|   */
          437|   flatten = x: if isList x then concatMap (y: flatten y) x else [ x ];
             |                                 ^
          438|

       … while calling anonymous lambda
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/lists.nix:437:44:
          436|   */
          437|   flatten = x: if isList x then concatMap (y: flatten y) x else [ x ];
             |                                            ^
          438|

       … from call site
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/lists.nix:437:47:
          436|   */
          437|   flatten = x: if isList x then concatMap (y: flatten y) x else [ x ];
             |                                               ^
          438|

       … while calling 'flatten'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/lists.nix:437:13:
          436|   */
          437|   flatten = x: if isList x then concatMap (y: flatten y) x else [ x ];
             |             ^
          438|

       … while calling the 'concatMap' builtin
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/lists.nix:437:33:
          436|   */
          437|   flatten = x: if isList x then concatMap (y: flatten y) x else [ x ];
             |                                 ^
          438|

       … while calling anonymous lambda
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/lists.nix:437:44:
          436|   */
          437|   flatten = x: if isList x then concatMap (y: flatten y) x else [ x ];
             |                                            ^
          438|

       … from call site
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/lists.nix:437:47:
          436|   */
          437|   flatten = x: if isList x then concatMap (y: flatten y) x else [ x ];
             |                                               ^
          438|

       … while calling 'flatten'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/lists.nix:437:13:
          436|   */
          437|   flatten = x: if isList x then concatMap (y: flatten y) x else [ x ];
             |             ^
          438|

       … while evaluating a branch condition
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/lists.nix:437:16:
          436|   */
          437|   flatten = x: if isList x then concatMap (y: flatten y) x else [ x ];
             |                ^
          438|

       … while calling the 'isList' builtin
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/lists.nix:437:19:
          436|   */
          437|   flatten = x: if isList x then concatMap (y: flatten y) x else [ x ];
             |                   ^
          438|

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

       … while evaluating derivation 'autosubsync-mpv-0-unstable-2024-10-29'
         whose name attribute is located at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/pkgs/stdenv/generic/make-derivation.nix:468:13

       … while evaluating attribute 'patchPhase' of derivation 'autosubsync-mpv-0-unstable-2024-10-29'

       … while calling anonymous lambda
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/attrsets.nix:1529:14:
         1528|         zipAttrsWith (
         1529|           n: values:
             |              ^
         1530|           let

       … while calling the 'head' builtin
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/attrsets.nix:1534:13:
         1533|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1534|             head values
             |             ^
         1535|           else

       … from call site
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/pkgs/applications/video/mpv/scripts/autosubsync-mpv.nix:23:65:
           22|     substituteInPlace autosubsync.lua                                            \
           23|       --replace-warn 'ffsubsync_path = ""' 'ffsubsync_path = "${lib.getExe ffsubsync}"' \
             |                                                                 ^
           24|       --replace-warn 'audio_subsync_tool = "ask"' 'audio_subsync_tool = "ffsubsync"' \

       … while calling 'getExe'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/meta.nix:433:5:
          432|   getExe =
          433|     x:
             |     ^
          434|     getExe' x (

       … from call site
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/meta.nix:434:5:
          433|     x:
          434|     getExe' x (
             |     ^
          435|       x.meta.mainProgram or (

       … while calling 'getExe''
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/meta.nix:479:8:
          478|   getExe' =
          479|     x: y:
             |        ^
          480|     assert assertMsg (isDerivation x)

       … while evaluating the attribute 'out.outPath'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/customisation.nix:400:13:
          399|               drv.${outputName}.drvPath;
          400|             outPath =
             |             ^
          401|               assert condition;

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

       … while evaluating derivation 'ffsubsync-0.4.29'
         whose name attribute is located at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/pkgs/stdenv/generic/make-derivation.nix:468:13

       … while evaluating attribute 'propagatedBuildInputs' of derivation 'ffsubsync-0.4.29'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/pkgs/stdenv/generic/make-derivation.nix:530:13:
          529|             depsHostHostPropagated = elemAt (elemAt propagatedDependencies 1) 0;
          530|             propagatedBuildInputs = elemAt (elemAt propagatedDependencies 1) 1;
             |             ^
          531|             depsTargetTargetPropagated = elemAt (elemAt propagatedDependencies 2) 0;

       … while evaluating the attribute 'out.outPath'
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/customisation.nix:400:13:
          399|               drv.${outputName}.drvPath;
          400|             outPath =
             |             ^
          401|               assert condition;

       … in the condition of the assert statement
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/lib/customisation.nix:401:15:
          400|             outPath =
          401|               assert condition;
             |               ^
          402|               drv.${outputName}.outPath;

       … in the right operand of the IMPL (->) operator
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/pkgs/development/interpreters/python/mk-python-derivation.nix:462:11:
          461|           drv.disabled
          462|           -> throw "${removePrefix namePrefix drv.name} not supported for interpreter ${python.executable}"
             |           ^
          463|         ) { } drv

       … while calling the 'throw' builtin
         at /nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source/pkgs/development/interpreters/python/mk-python-derivation.nix:462:14:
          461|           drv.disabled
          462|           -> throw "${removePrefix namePrefix drv.name} not supported for interpreter ${python.executable}"
             |              ^
          463|         ) { } drv

       error: future-1.0.0 not supported for interpreter python3.13
Command '['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', 'git+file:///home/nich/NichFlake#nixosConfigurations."Default".config.system.build.toplevel', '--show-trace', '--no-link']' returned non-zero exit status 1.nixos出现报错怎么处理
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.9-xanmod1, NixOS, 25.11 (Xantusia), 25.11.20250619.08f2208`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/418949
