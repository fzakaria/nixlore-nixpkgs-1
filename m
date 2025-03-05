From: "Zerodya" <Zerodya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure. Getting error "The top-level plasma-workspace alias has been removed." but I can't trace back the reason
Date: Wed, 05 Mar 2025 14:15:21 +0000
Message-ID: <387306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387306
X-GitHub-Login: Zerodya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since a few weeks I can't rebuild my system anymore, because I face this build error:
```
error:
       … while calling the 'head' builtin
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/attrsets.nix:1574:11:
         1573|         || pred here (elemAt values 1) (head values) then
         1574|           head values
             |           ^
         1575|         else

       … while evaluating the attribute 'value'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:927:9:
          926|     in warnDeprecation opt //
          927|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          928|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: The top-level plasma-workspace alias has been removed.

       Please explicitly use kdePackages.plasma-workspace for the latest Qt 6-based version,
       or libsForQt5.plasma-workspace for the deprecated Qt 5 version.

       Note that Qt 5 versions of most KDE software will be removed in NixOS 25.11.
```
There is no sign of `plasma-workspace` anywhere in my flake.

I have already tried:
- Adding `kdePackages.plasma-workspace` or `libsForQt5.plasma-workspace` explicitly to system packages
- Disabling kde and qt targets in Stylix (home-manager)
- Commenting out my plasma.nix file from my config altogether, effectively removing kde plasma from my system, since I mainly use Hyprland anyway

Yet none of these worked, and I have no idea what the source of the problem is, because nix errors don't help at all.

Expand for full trace log
```
error:
       … while calling anonymous lambda
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/attrsets.nix:1570:24:
         1569|     let f = attrPath:
         1570|       zipAttrsWith (n: values:
             |                        ^
         1571|         let here = attrPath ++ [n]; in

       … while calling the 'head' builtin
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/attrsets.nix:1574:11:
         1573|         || pred here (elemAt values 1) (head values) then
         1574|           head values
             |           ^
         1575|         else

       … while calling anonymous lambda
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/attrsets.nix:1204:18:
         1203|         mapAttrs
         1204|           (name: value:
             |                  ^
         1205|             if isAttrs value && cond value

       … from call site
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/attrsets.nix:1207:18:
         1206|             then recurse (path ++ [ name ]) value
         1207|             else f (path ++ [ name ]) value);
             |                  ^
         1208|     in

       … while calling anonymous lambda
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:256:72:
          255|           # For definitions that have an associated option
          256|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          257|

       … while evaluating the attribute 'value'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:927:9:
          926|     in warnDeprecation opt //
          927|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          928|         inherit (res.defsFinal') highestPrio;

       … while calling the 'addErrorContext' builtin
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:927:17:
          926|     in warnDeprecation opt //
          927|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |                 ^
          928|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:962:5:
          961|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          962|     mergedValue =
             |     ^
          963|       if isDefined then

       … while evaluating a branch condition
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:963:7:
          962|     mergedValue =
          963|       if isDefined then
             |       ^
          964|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal

       … while evaluating the attribute 'values'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:956:9:
          955|       in {
          956|         values = defs''';
             |         ^
          957|         inherit (defs'') highestPrio;

       … while evaluating a branch condition
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:952:11:
          951|           # Avoid sorting if we don't have to.
          952|           if any (def: def.value._type or "" == "order") defs''.values
             |           ^
          953|           then sortProperties defs''.values

       … while calling the 'any' builtin
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:952:14:
          951|           # Avoid sorting if we don't have to.
          952|           if any (def: def.value._type or "" == "order") defs''.values
             |              ^
          953|           then sortProperties defs''.values

       … while evaluating the attribute 'values'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:1079:7:
         1078|     in {
         1079|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
         1080|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:1079:16:
         1078|     in {
         1079|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |                ^
         1080|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:942:17:
          941|         # Process mkMerge and mkIf properties.
          942|         defs' = concatMap (m:
             |                 ^
          943|           map (value: { inherit (m) file; inherit value; }) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while calling anonymous lambda
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:942:28:
          941|         # Process mkMerge and mkIf properties.
          942|         defs' = concatMap (m:
             |                            ^
          943|           map (value: { inherit (m) file; inherit value; }) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while calling the 'map' builtin
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:943:11:
          942|         defs' = concatMap (m:
          943|           map (value: { inherit (m) file; inherit value; }) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |           ^
          944|         ) defs;

       … while calling the 'addErrorContext' builtin
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:943:62:
          942|         defs' = concatMap (m:
          943|           map (value: { inherit (m) file; inherit value; }) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                              ^
          944|         ) defs;

       … while evaluating definitions from `/nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/nixos/modules/system/activation/top-level.nix':

       … from call site
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:943:128:
          942|         defs' = concatMap (m:
          943|           map (value: { inherit (m) file; inherit value; }) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                ^
          944|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:1030:25:
         1029|   */
         1030|   dischargeProperties = def:
             |                         ^
         1031|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:1031:5:
         1030|   dischargeProperties = def:
         1031|     if def._type or "" == "merge" then
             |     ^
         1032|       concatMap dischargeProperties def.contents

       … while evaluating 'def' to select '_type' on it
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:1031:8:
         1030|   dischargeProperties = def:
         1031|     if def._type or "" == "merge" then
             |        ^
         1032|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:665:53:
          664|                 (n: value:
          665|                   [{ inherit (module) file; inherit value; }]
             |                                                     ^
          666|                 )

       … from call site
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/nixos/modules/system/activation/top-level.nix:74:10:
           73|     then throw "\nFailed assertions:\n${concatStringsSep "\n" (map (x: "- ${x}") failedAssertions)}"
           74|     else showWarnings config.warnings baseSystem;
             |          ^
           75|

       … while calling 'showWarnings'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/trivial.nix:972:28:
          971|
          972|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                            ^
          973|

       … from call site
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/trivial.nix:972:33:
          971|
          972|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                                 ^
          973|

       … while calling 'foldr'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/lists.nix:122:20:
          121|   */
          122|   foldr = op: nul: list:
             |                    ^
          123|     let

       … from call site
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/lists.nix:129:8:
          128|         else op (elemAt list n) (fold' (n + 1));
          129|     in fold' 0;
             |        ^
          130|

       … while calling 'fold''
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/lists.nix:125:15:
          124|       len = length list;
          125|       fold' = n:
             |               ^
          126|         if n == len

       … while evaluating a branch condition
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/lists.nix:126:9:
          125|       fold' = n:
          126|         if n == len
             |         ^
          127|         then nul

       … while calling the 'length' builtin
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/lists.nix:124:13:
          123|     let
          124|       len = length list;
             |             ^
          125|       fold' = n:

       … from call site
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/nixos/modules/system/activation/top-level.nix:74:23:
           73|     then throw "\nFailed assertions:\n${concatStringsSep "\n" (map (x: "- ${x}") failedAssertions)}"
           74|     else showWarnings config.warnings baseSystem;
             |                       ^
           75|

       … while calling anonymous lambda
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/attrsets.nix:1204:18:
         1203|         mapAttrs
         1204|           (name: value:
             |                  ^
         1205|             if isAttrs value && cond value

       … from call site
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/attrsets.nix:1207:18:
         1206|             then recurse (path ++ [ name ]) value
         1207|             else f (path ++ [ name ]) value);
             |                  ^
         1208|     in

       … while calling anonymous lambda
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:256:72:
          255|           # For definitions that have an associated option
          256|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          257|

       … while evaluating the attribute 'value'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:927:9:
          926|     in warnDeprecation opt //
          927|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          928|         inherit (res.defsFinal') highestPrio;

       … while calling the 'addErrorContext' builtin
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:927:17:
          926|     in warnDeprecation opt //
          927|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |                 ^
          928|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `warnings':

       (11 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/nixos/modules/system/boot/systemd.nix':

       … from call site
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:943:128:
          942|         defs' = concatMap (m:
          943|           map (value: { inherit (m) file; inherit value; }) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                ^
          944|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:1030:25:
         1029|   */
         1030|   dischargeProperties = def:
             |                         ^
         1031|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:1031:5:
         1030|   dischargeProperties = def:
         1031|     if def._type or "" == "merge" then
             |     ^
         1032|       concatMap dischargeProperties def.contents

       … while evaluating 'def' to select '_type' on it
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:1031:8:
         1030|   dischargeProperties = def:
         1031|     if def._type or "" == "merge" then
             |        ^
         1032|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:665:53:
          664|                 (n: value:
          665|                   [{ inherit (module) file; inherit value; }]
             |                                                     ^
          666|                 )

       … while calling the 'concatLists' builtin
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/nixos/modules/system/boot/systemd.nix:439:8:
          438|       mkMountNetOnlineWarns = typeStr: defs: lib.concatLists (map (m: mkOneNetOnlineWarn typeStr m.what m) defs);
          439|     in concatLists (
             |        ^
          440|       mapAttrsToList

       … while calling anonymous lambda
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/attrsets.nix:1095:10:
         1094|     attrs:
         1095|     map (name: f name attrs.${name}) (attrNames attrs);
             |          ^
         1096|

       … from call site
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/attrsets.nix:1095:16:
         1094|     attrs:
         1095|     map (name: f name attrs.${name}) (attrNames attrs);
             |                ^
         1096|

       … while calling anonymous lambda
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/nixos/modules/system/boot/systemd.nix:441:16:
          440|       mapAttrsToList
          441|         (name: service:
             |                ^
          442|           let

       … while calling the 'concatLists' builtin
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/nixos/modules/system/boot/systemd.nix:447:13:
          446|           in
          447|             concatLists [
             |             ^
          448|               (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))

       … from call site
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/nixos/modules/system/boot/systemd.nix:448:16:
          447|             concatLists [
          448|               (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))
             |                ^
          449|                 "Service '${name}.service' with 'Type=oneshot' cannot have 'Restart=always' or 'Restart=on-success'"

       … while calling 'optional'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/lists.nix:785:20:
          784|   */
          785|   optional = cond: elem: if cond then [elem] else [];
             |                    ^
          786|

       … while evaluating a branch condition
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/lists.nix:785:26:
          784|   */
          785|   optional = cond: elem: if cond then [elem] else [];
             |                          ^
          786|

       … in the left operand of the AND (&&) operator
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/nixos/modules/system/boot/systemd.nix:448:44:
          447|             concatLists [
          448|               (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))
             |                                            ^
          449|                 "Service '${name}.service' with 'Type=oneshot' cannot have 'Restart=always' or 'Restart=on-success'"

       … while evaluating 'service.serviceConfig' to select 'Type' on it
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/nixos/modules/system/boot/systemd.nix:443:20:
          442|           let
          443|             type = service.serviceConfig.Type or "";
             |                    ^
          444|             restart = service.serviceConfig.Restart or "no";

       … from call site
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/nixos/modules/system/boot/systemd.nix:443:20:
          442|           let
          443|             type = service.serviceConfig.Type or "";
             |                    ^
          444|             restart = service.serviceConfig.Restart or "no";

       … while calling anonymous lambda
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/attrsets.nix:1204:18:
         1203|         mapAttrs
         1204|           (name: value:
             |                  ^
         1205|             if isAttrs value && cond value

       … from call site
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/attrsets.nix:1207:18:
         1206|             then recurse (path ++ [ name ]) value
         1207|             else f (path ++ [ name ]) value);
             |                  ^
         1208|     in

       … while calling anonymous lambda
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:256:72:
          255|           # For definitions that have an associated option
          256|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          257|

       … while evaluating the attribute 'value'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:927:9:
          926|     in warnDeprecation opt //
          927|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          928|         inherit (res.defsFinal') highestPrio;

       … while calling the 'addErrorContext' builtin
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:927:17:
          926|     in warnDeprecation opt //
          927|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |                 ^
          928|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `systemd.services.home-manager-alpha.serviceConfig':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:962:5:
          961|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          962|     mergedValue =
             |     ^
          963|       if isDefined then

       … from call site
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:964:59:
          963|       if isDefined then
          964|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
             |                                                           ^
          965|         else let allInvalid = filter (def: ! type.check def.value) defsFinal;

       … while calling anonymous lambda
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/types.nix:714:14:
          713|         # Non-lazy merge Function
          714|         loc: defs:
             |              ^
          715|           mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:

       … while calling the 'mapAttrs' builtin
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/types.nix:715:11:
          714|         loc: defs:
          715|           mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:
             |           ^
          716|               (mergeDefinitions (loc ++ [name]) elemType (defs)).optionalValue

       … from call site
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/types.nix:715:37:
          714|         loc: defs:
          715|           mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:
             |                                     ^
          716|               (mergeDefinitions (loc ++ [name]) elemType (defs)).optionalValue

       … while calling 'filterAttrs'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/attrsets.nix:646:5:
          645|     pred:
          646|     set:
             |     ^
          647|     removeAttrs set (filter (name: ! pred name set.${name}) (attrNames set));

       … while calling the 'removeAttrs' builtin
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/attrsets.nix:647:5:
          646|     set:
          647|     removeAttrs set (filter (name: ! pred name set.${name}) (attrNames set));
             |     ^
          648|

       … while calling the 'filter' builtin
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/attrsets.nix:647:22:
          646|     set:
          647|     removeAttrs set (filter (name: ! pred name set.${name}) (attrNames set));
             |                      ^
          648|

       … while calling anonymous lambda
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/attrsets.nix:647:30:
          646|     set:
          647|     removeAttrs set (filter (name: ! pred name set.${name}) (attrNames set));
             |                              ^
          648|

       … in the argument of the not operator
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/attrsets.nix:647:38:
          646|     set:
          647|     removeAttrs set (filter (name: ! pred name set.${name}) (attrNames set));
             |                                      ^
          648|

       … from call site
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/attrsets.nix:647:38:
          646|     set:
          647|     removeAttrs set (filter (name: ! pred name set.${name}) (attrNames set));
             |                                      ^
          648|

       … while calling anonymous lambda
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/types.nix:715:53:
          714|         loc: defs:
          715|           mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:
             |                                                     ^
          716|               (mergeDefinitions (loc ++ [name]) elemType (defs)).optionalValue

       … from call site
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/attrsets.nix:647:48:
          646|     set:
          647|     removeAttrs set (filter (name: ! pred name set.${name}) (attrNames set));
             |                                                ^
          648|

       … while calling anonymous lambda
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/types.nix:715:88:
          714|         loc: defs:
          715|           mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:
             |                                                                                        ^
          716|               (mergeDefinitions (loc ++ [name]) elemType (defs)).optionalValue

       … while evaluating the attribute 'optionalValue'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:974:5:
          973|
          974|     optionalValue =
             |     ^
          975|       if isDefined then { value = mergedValue; }

       … while evaluating a branch condition
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:975:7:
          974|     optionalValue =
          975|       if isDefined then { value = mergedValue; }
             |       ^
          976|       else {};

       (9 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/drirgwxkns4qxkdgl5akdqnvmr6rlarv-source/nixos':

       … from call site
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:943:128:
          942|         defs' = concatMap (m:
          943|           map (value: { inherit (m) file; inherit value; }) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                ^
          944|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:1030:25:
         1029|   */
         1030|   dischargeProperties = def:
             |                         ^
         1031|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:1031:5:
         1030|   dischargeProperties = def:
         1031|     if def._type or "" == "merge" then
             |     ^
         1032|       concatMap dischargeProperties def.contents

       … while evaluating 'def' to select '_type' on it
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:1031:8:
         1030|   dischargeProperties = def:
         1031|     if def._type or "" == "merge" then
             |        ^
         1032|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/types.nix:666:71:
          665|       # Push down position info.
          666|       pushPositions = map (def: mapAttrs (n: v: { inherit (def) file; value = v; }) def.value);
             |                                                                       ^
          667|       binOp = lhs: rhs:

       … while calling the 'getAttr' builtin
         at /builtin/derivation.nix:1:500:
       … while calling the 'derivationStrict' builtin
         at /builtin/derivation.nix:1:208:
       … while evaluating derivation 'home-manager-generation'
         whose name attribute is located at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/pkgs/stdenv/generic/make-derivation.nix:375:7

       … while evaluating attribute 'buildCommand' of derivation 'home-manager-generation'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/pkgs/build-support/trivial-builders/default.nix:63:17:
           62|         enableParallelBuilding = true;
           63|         inherit buildCommand name;
             |                 ^
           64|         passAsFile = [ "buildCommand" ]

       … while calling the 'getAttr' builtin
         at /builtin/derivation.nix:1:500:
       … while calling the 'derivationStrict' builtin
         at /builtin/derivation.nix:1:208:
       … while evaluating derivation 'home-manager-files'
         whose name attribute is located at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/pkgs/stdenv/generic/make-derivation.nix:375:7

       … while evaluating attribute 'buildCommand' of derivation 'home-manager-files'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/pkgs/build-support/trivial-builders/default.nix:63:17:
           62|         enableParallelBuilding = true;
           63|         inherit buildCommand name;
             |                 ^
           64|         passAsFile = [ "buildCommand" ]

       … while calling the 'concatStringsSep' builtin
         at /nix/store/drirgwxkns4qxkdgl5akdqnvmr6rlarv-source/modules/files.nix:327:12:
          326|         }
          327|       '' + concatStrings (
             |            ^
          328|         mapAttrsToList (n: v: ''

       … while calling anonymous lambda
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/attrsets.nix:1095:10:
         1094|     attrs:
         1095|     map (name: f name attrs.${name}) (attrNames attrs);
             |          ^
         1096|

       … from call site
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/attrsets.nix:1095:16:
         1094|     attrs:
         1095|     map (name: f name attrs.${name}) (attrNames attrs);
             |                ^
         1096|

       … while calling anonymous lambda
         at /nix/store/drirgwxkns4qxkdgl5akdqnvmr6rlarv-source/modules/files.nix:328:28:
          327|       '' + concatStrings (
          328|         mapAttrsToList (n: v: ''
             |                            ^
          329|           insertFile ${

       … from call site
         at /nix/store/drirgwxkns4qxkdgl5akdqnvmr6rlarv-source/modules/files.nix:330:13:
          329|           insertFile ${
          330|             escapeShellArgs [
             |             ^
          331|               (sourceStorePath v)

       … while calling 'concatMapStringsSep'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/strings.nix:232:5:
          231|     f:
          232|     list: concatStringsSep sep (map f list);
             |     ^
          233|

       … while calling the 'concatStringsSep' builtin
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/strings.nix:232:11:
          231|     f:
          232|     list: concatStringsSep sep (map f list);
             |           ^
          233|

       … while calling 'escapeShellArg'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/strings.nix:1093:20:
         1092|   */
         1093|   escapeShellArg = arg:
             |                    ^
         1094|     let

       … while evaluating a branch condition
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/strings.nix:1097:7:
         1096|     in
         1097|       if match "[[:alnum:],._+:@%/-]+" string == null
             |       ^
         1098|       then "'${replaceStrings ["'"] ["'\\''"] string}'"

       … while calling the 'match' builtin
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/strings.nix:1097:10:
         1096|     in
         1097|       if match "[[:alnum:],._+:@%/-]+" string == null
             |          ^
         1098|       then "'${replaceStrings ["'"] ["'\\''"] string}'"

       … while evaluating the second argument passed to builtins.match

       … while calling the 'toString' builtin
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/strings.nix:1095:16:
         1094|     let
         1095|       string = toString arg;
             |                ^
         1096|     in

       … from call site
         at /nix/store/drirgwxkns4qxkdgl5akdqnvmr6rlarv-source/modules/files.nix:331:16:
          330|             escapeShellArgs [
          331|               (sourceStorePath v)
             |                ^
          332|               v.target

       … while calling 'sourceStorePath'
         at /nix/store/drirgwxkns4qxkdgl5akdqnvmr6rlarv-source/modules/files.nix:15:21:
           14|
           15|   sourceStorePath = file:
             |                     ^
           16|     let

       … while evaluating a branch condition
         at /nix/store/drirgwxkns4qxkdgl5akdqnvmr6rlarv-source/modules/files.nix:20:7:
           19|     in
           20|       if builtins.hasContext sourcePath
             |       ^
           21|       then file.source

       … while calling the 'hasContext' builtin
         at /nix/store/drirgwxkns4qxkdgl5akdqnvmr6rlarv-source/modules/files.nix:20:10:
           19|     in
           20|       if builtins.hasContext sourcePath
             |          ^
           21|       then file.source

       … while evaluating the argument passed to builtins.hasContext

       … while calling the 'toString' builtin
         at /nix/store/drirgwxkns4qxkdgl5akdqnvmr6rlarv-source/modules/files.nix:17:20:
           16|     let
           17|       sourcePath = toString file.source;
             |                    ^
           18|       sourceName = config.lib.strings.storeFileName (baseNameOf sourcePath);

       … from call site
         at /nix/store/drirgwxkns4qxkdgl5akdqnvmr6rlarv-source/modules/files.nix:17:29:
           16|     let
           17|       sourcePath = toString file.source;
             |                             ^
           18|       sourceName = config.lib.strings.storeFileName (baseNameOf sourcePath);

       … while calling anonymous lambda
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/attrsets.nix:1204:18:
         1203|         mapAttrs
         1204|           (name: value:
             |                  ^
         1205|             if isAttrs value && cond value

       … from call site
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/attrsets.nix:1207:18:
         1206|             then recurse (path ++ [ name ]) value
         1207|             else f (path ++ [ name ]) value);
             |                  ^
         1208|     in

       … while calling anonymous lambda
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:256:72:
          255|           # For definitions that have an associated option
          256|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          257|

       … while evaluating the attribute 'value'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:927:9:
          926|     in warnDeprecation opt //
          927|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          928|         inherit (res.defsFinal') highestPrio;

       … while calling the 'addErrorContext' builtin
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:927:17:
          926|     in warnDeprecation opt //
          927|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |                 ^
          928|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `home-manager.users.alpha.home.file."/home/alpha/.config/systemd/user/graphical-session.target.wants/xembed-sni-proxy.service".source':

       (11 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/drirgwxkns4qxkdgl5akdqnvmr6rlarv-source/modules/misc/xdg.nix':

       … from call site
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:943:128:
          942|         defs' = concatMap (m:
          943|           map (value: { inherit (m) file; inherit value; }) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                ^
          944|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:1030:25:
         1029|   */
         1030|   dischargeProperties = def:
             |                         ^
         1031|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:1031:5:
         1030|   dischargeProperties = def:
         1031|     if def._type or "" == "merge" then
             |     ^
         1032|       concatMap dischargeProperties def.contents

       … while evaluating 'def' to select '_type' on it
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:1031:8:
         1030|   dischargeProperties = def:
         1031|     if def._type or "" == "merge" then
             |        ^
         1032|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:665:53:
          664|                 (n: value:
          665|                   [{ inherit (module) file; inherit value; }]
             |                                                     ^
          666|                 )

       … from call site
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:665:53:
          664|                 (n: value:
          665|                   [{ inherit (module) file; inherit value; }]
             |                                                     ^
          666|                 )

       … while calling anonymous lambda
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/attrsets.nix:1204:18:
         1203|         mapAttrs
         1204|           (name: value:
             |                  ^
         1205|             if isAttrs value && cond value

       … from call site
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/attrsets.nix:1207:18:
         1206|             then recurse (path ++ [ name ]) value
         1207|             else f (path ++ [ name ]) value);
             |                  ^
         1208|     in

       … while calling anonymous lambda
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:256:72:
          255|           # For definitions that have an associated option
          256|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          257|

       … while evaluating the attribute 'value'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:927:9:
          926|     in warnDeprecation opt //
          927|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          928|         inherit (res.defsFinal') highestPrio;

       … while calling the 'addErrorContext' builtin
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:927:17:
          926|     in warnDeprecation opt //
          927|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |                 ^
          928|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `home-manager.users.alpha.xdg.configFile."systemd/user/graphical-session.target.wants/xembed-sni-proxy.service".source':

       (11 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/drirgwxkns4qxkdgl5akdqnvmr6rlarv-source/modules/systemd.nix':

       (7 duplicate frames omitted)

       … while evaluating derivation 'xembed-sni-proxy.service'
         whose name attribute is located at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/pkgs/stdenv/generic/make-derivation.nix:375:7

       … while evaluating attribute 'text' of derivation 'xembed-sni-proxy.service'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/pkgs/build-support/trivial-builders/default.nix:106:17:
          105|       ({
          106|         inherit text executable checkPhase allowSubstitutes preferLocalBuild;
             |                 ^
          107|         passAsFile = [ "text" ]

       … from call site
         at /nix/store/drirgwxkns4qxkdgl5akdqnvmr6rlarv-source/modules/systemd.nix:41:16:
           40|         name = pathSafeName;
           41|         text = toSystemdIni serviceCfg;
             |                ^
           42|         destination = "/${filename}";

       … while calling 'toINI'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/generators.nix:232:6:
          231|     listsAsDuplicateKeys ? false
          232|   }: attrsOfAttrs:
             |      ^
          233|     let

       … from call site
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/generators.nix:243:7:
          242|       # map input to ini sections
          243|       mapAttrsToStringsSep "\n" mkSection attrsOfAttrs;
             |       ^
          244|

       … while calling 'mapAttrsToStringsSep'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/generators.nix:235:44:
          234|         # map function to string for each key val
          235|         mapAttrsToStringsSep = sep: mapFn: attrs:
             |                                            ^
          236|           concatStringsSep sep

       … while calling the 'concatStringsSep' builtin
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/generators.nix:236:11:
          235|         mapAttrsToStringsSep = sep: mapFn: attrs:
          236|           concatStringsSep sep
             |           ^
          237|             (mapAttrsToList mapFn attrs);

       … while calling anonymous lambda
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/attrsets.nix:1095:10:
         1094|     attrs:
         1095|     map (name: f name attrs.${name}) (attrNames attrs);
             |          ^
         1096|

       … from call site
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/attrsets.nix:1095:16:
         1094|     attrs:
         1095|     map (name: f name attrs.${name}) (attrNames attrs);
             |                ^
         1096|

       … while calling 'mkSection'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/generators.nix:238:31:
          237|             (mapAttrsToList mapFn attrs);
          238|         mkSection = sectName: sectValues: ''
             |                               ^
          239|           [${mkSectionName sectName}]

       … from call site
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/generators.nix:240:14:
          239|           [${mkSectionName sectName}]
          240|         '' + toKeyValue { inherit mkKeyValue listsAsDuplicateKeys; } sectValues;
             |              ^
          241|     in

       … while calling anonymous lambda
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/generators.nix:183:6:
          182|         else k: v: [ (mkLine k v) ];
          183|   in attrs: concatStrings (concatLists (mapAttrsToList mkLines attrs));
             |      ^
          184|

       … while calling the 'concatStringsSep' builtin
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/generators.nix:183:13:
          182|         else k: v: [ (mkLine k v) ];
          183|   in attrs: concatStrings (concatLists (mapAttrsToList mkLines attrs));
             |             ^
          184|

       … while calling the 'concatLists' builtin
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/generators.nix:183:28:
          182|         else k: v: [ (mkLine k v) ];
          183|   in attrs: concatStrings (concatLists (mapAttrsToList mkLines attrs));
             |                            ^
          184|

       … from call site
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/generators.nix:183:41:
          182|         else k: v: [ (mkLine k v) ];
          183|   in attrs: concatStrings (concatLists (mapAttrsToList mkLines attrs));
             |                                         ^
          184|

       … while calling 'mapAttrsToList'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/attrsets.nix:1094:5:
         1093|     f:
         1094|     attrs:
             |     ^
         1095|     map (name: f name attrs.${name}) (attrNames attrs);

       … while calling the 'map' builtin
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/attrsets.nix:1095:5:
         1094|     attrs:
         1095|     map (name: f name attrs.${name}) (attrNames attrs);
             |     ^
         1096|

       … while calling the 'attrNames' builtin
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/attrsets.nix:1095:39:
         1094|     attrs:
         1095|     map (name: f name attrs.${name}) (attrNames attrs);
             |                                       ^
         1096|

       … from call site
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/attrsets.nix:1095:23:
         1094|     attrs:
         1095|     map (name: f name attrs.${name}) (attrNames attrs);
             |                       ^
         1096|

       … while calling anonymous lambda
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/types.nix:715:24:
          714|         loc: defs:
          715|           mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:
             |                        ^
          716|               (mergeDefinitions (loc ++ [name]) elemType (defs)).optionalValue

       … while evaluating the attribute 'value'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:975:27:
          974|     optionalValue =
          975|       if isDefined then { value = mergedValue; }
             |                           ^
          976|       else {};

       (24 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/drirgwxkns4qxkdgl5akdqnvmr6rlarv-source/modules/services/xembed-sni-proxy.nix':

       … from call site
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:943:128:
          942|         defs' = concatMap (m:
          943|           map (value: { inherit (m) file; inherit value; }) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                ^
          944|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:1030:25:
         1029|   */
         1030|   dischargeProperties = def:
             |                         ^
         1031|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:1031:5:
         1030|   dischargeProperties = def:
         1031|     if def._type or "" == "merge" then
             |     ^
         1032|       concatMap dischargeProperties def.contents

       … while evaluating 'def' to select '_type' on it
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:1031:8:
         1030|   dischargeProperties = def:
         1031|     if def._type or "" == "merge" then
             |        ^
         1032|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/types.nix:666:71:
          665|       # Push down position info.
          666|       pushPositions = map (def: mapAttrs (n: v: { inherit (def) file; value = v; }) def.value);
             |                                                                       ^
          667|       binOp = lhs: rhs:

       … from call site
         at /nix/store/drirgwxkns4qxkdgl5akdqnvmr6rlarv-source/modules/services/xembed-sni-proxy.nix:45:24:
           44|         Environment = [ "PATH=${config.home.profileDirectory}/bin" ];
           45|         ExecStart = "${cfg.package}/bin/xembedsniproxy";
             |                        ^
           46|         Restart = "on-abort";

       … while calling anonymous lambda
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/attrsets.nix:1204:18:
         1203|         mapAttrs
         1204|           (name: value:
             |                  ^
         1205|             if isAttrs value && cond value

       … from call site
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/attrsets.nix:1207:18:
         1206|             then recurse (path ++ [ name ]) value
         1207|             else f (path ++ [ name ]) value);
             |                  ^
         1208|     in

       … while calling anonymous lambda
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:256:72:
          255|           # For definitions that have an associated option
          256|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          257|

       … while evaluating the attribute 'value'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:927:9:
          926|     in warnDeprecation opt //
          927|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          928|         inherit (res.defsFinal') highestPrio;

       … while calling the 'addErrorContext' builtin
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:927:17:
          926|     in warnDeprecation opt //
          927|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |                 ^
          928|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `home-manager.users.alpha.services.xembed-sni-proxy.package':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:962:5:
          961|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          962|     mergedValue =
             |     ^
          963|       if isDefined then

       … while evaluating a branch condition
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:963:7:
          962|     mergedValue =
          963|       if isDefined then
             |       ^
          964|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal

       … while evaluating the attribute 'values'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:956:9:
          955|       in {
          956|         values = defs''';
             |         ^
          957|         inherit (defs'') highestPrio;

       … while evaluating a branch condition
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:952:11:
          951|           # Avoid sorting if we don't have to.
          952|           if any (def: def.value._type or "" == "order") defs''.values
             |           ^
          953|           then sortProperties defs''.values

       … while calling the 'any' builtin
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:952:14:
          951|           # Avoid sorting if we don't have to.
          952|           if any (def: def.value._type or "" == "order") defs''.values
             |              ^
          953|           then sortProperties defs''.values

       … while calling anonymous lambda
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:952:19:
          951|           # Avoid sorting if we don't have to.
          952|           if any (def: def.value._type or "" == "order") defs''.values
             |                   ^
          953|           then sortProperties defs''.values

       … while evaluating the attribute 'value._type'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:1077:73:
         1076|       highestPrio = foldl' (prio: def: min (getPrio def) prio) 9999 defs;
         1077|       strip = def: if def.value._type or "" == "override" then def // { value = def.value.content; } else def;
             |                                                                         ^
         1078|     in {

       … while evaluating 'def.value' to select '_type' on it
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:952:24:
          951|           # Avoid sorting if we don't have to.
          952|           if any (def: def.value._type or "" == "order") defs''.values
             |                        ^
          953|           then sortProperties defs''.values

       … while evaluating the attribute 'value.content'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/lib/modules.nix:1190:24:
         1189|     { _type = "override";
         1190|       inherit priority content;
             |                        ^
         1191|     };

       … while evaluating the attribute 'default'
         at /nix/store/drirgwxkns4qxkdgl5akdqnvmr6rlarv-source/modules/services/xembed-sni-proxy.nix:18:9:
           17|         type = types.package;
           18|         default = pkgs.plasma-workspace;
             |         ^
           19|         defaultText = literalExpression "pkgs.plasma-workspace";

       … from call site
         at /nix/store/drirgwxkns4qxkdgl5akdqnvmr6rlarv-source/modules/services/xembed-sni-proxy.nix:18:19:
           17|         type = types.package;
           18|         default = pkgs.plasma-workspace;
             |                   ^
           19|         defaultText = literalExpression "pkgs.plasma-workspace";

       … while calling anonymous lambda
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/pkgs/top-level/aliases.nix:90:36:
           89|
           90|   plasma5Throws = lib.mapAttrs (k: _: makePlasma5Throw k) deprecatedPlasma5Packages;
             |                                    ^
           91|

       … from call site
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/pkgs/top-level/aliases.nix:90:39:
           89|
           90|   plasma5Throws = lib.mapAttrs (k: _: makePlasma5Throw k) deprecatedPlasma5Packages;
             |                                       ^
           91|

       … while calling 'makePlasma5Throw'
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/pkgs/top-level/aliases.nix:81:22:
           80|
           81|   makePlasma5Throw = name: throw ''
             |                      ^
           82|     The top-level ${name} alias has been removed.

       … caused by explicit throw
         at /nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source/pkgs/top-level/aliases.nix:81:28:
           80|
           81|   makePlasma5Throw = name: throw ''
             |                            ^
           82|     The top-level ${name} alias has been removed.

       error: The top-level plasma-workspace alias has been removed.

       Please explicitly use kdePackages.plasma-workspace for the latest Qt 6-based version,
       or libsForQt5.plasma-workspace for the deprecated Qt 5 version.

       Note that Qt 5 versions of most KDE software will be removed in NixOS 25.11.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/387306
