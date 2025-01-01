From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tor: undefined variable 'flatten'
Date: Wed, 01 Jan 2025 03:49:35 +0000
Message-ID: <369847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369847
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

`sudo nixos-rebuild switch` failed by `undefined variable 'flatten'`
```
error:
       … while calling the 'head' builtin
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/attrsets.nix:1574:11:
         1573|         || pred here (elemAt values 1) (head values) then
         1574|           head values
             |           ^
         1575|         else

       … while evaluating the attribute 'value'
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/modules.nix:846:9:
          845|     in warnDeprecation opt //
          846|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          847|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `warnings':

       … while evaluating definitions from `/nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.tor.serviceConfig':

       … while evaluating definitions from `/nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/nixos/modules/services/security/tor.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: undefined variable 'flatten'
       at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/nixos/modules/services/security/tor.nix:32:8:
           31|       )
           32|       (flatten [
             |        ^
           33|         cfg.settings.ORPort
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. enable tor by `tor.enable = true;`

## Expected behavior

switch success

## Additional context

full log
```
$ cat /proc/sys/kernel/hostname
$ nix --extra-experimental-features nix-command flakes build --out-link /tmp/nixos-rebuild.ucCVgm/nixos-rebuild /home/misile/repos/h3/projects/dsb/nix-configs/system#nixosConfigurations."nixos".config.system.build.nixos-rebuild -v --show-trace
warning: Git tree '/home/misile/repos/h3' is dirty
$ exec /nix/store/rd18dwsifrcyghim695q18nhvyfykxxg-nixos-rebuild/bin/nixos-rebuild switch -v --show-trace
$ cat /proc/sys/kernel/hostname
building the system configuration...
Building in flake mode.
$ nix --extra-experimental-features nix-command flakes build /home/misile/repos/h3/projects/dsb/nix-configs/system#nixosConfigurations."nixos".config.system.build.toplevel -v --show-trace --out-link /tmp/nixos-rebuild.O1JsRt/result
warning: Git tree '/home/misile/repos/h3' is dirty
error:
       … while calling anonymous lambda
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/attrsets.nix:1570:24:
         1569|     let f = attrPath:
         1570|       zipAttrsWith (n: values:
             |                        ^
         1571|         let here = attrPath ++ [n]; in

       … while calling the 'head' builtin
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/attrsets.nix:1574:11:
         1573|         || pred here (elemAt values 1) (head values) then
         1574|           head values
             |           ^
         1575|         else

       … while calling anonymous lambda
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/attrsets.nix:1204:18:
         1203|         mapAttrs
         1204|           (name: value:
             |                  ^
         1205|             if isAttrs value && cond value

       … from call site
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/attrsets.nix:1207:18:
         1206|             then recurse (path ++ [ name ]) value
         1207|             else f (path ++ [ name ]) value);
             |                  ^
         1208|     in

       … while calling anonymous lambda
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/modules.nix:254:72:
          253|           # For definitions that have an associated option
          254|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          255|

       … while evaluating the attribute 'value'
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/modules.nix:846:9:
          845|     in warnDeprecation opt //
          846|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          847|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/modules.nix:881:5:
          880|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          881|     mergedValue =
             |     ^
          882|       if isDefined then

       … while evaluating a branch condition
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/modules.nix:882:7:
          881|     mergedValue =
          882|       if isDefined then
             |       ^
          883|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal

       … while evaluating the attribute 'values'
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/modules.nix:875:9:
          874|       in {
          875|         values = defs''';
             |         ^
          876|         inherit (defs'') highestPrio;

       … while evaluating a branch condition
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/modules.nix:871:11:
          870|           # Avoid sorting if we don't have to.
          871|           if any (def: def.value._type or "" == "order") defs''.values
             |           ^
          872|           then sortProperties defs''.values

       … while calling the 'any' builtin
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/modules.nix:871:14:
          870|           # Avoid sorting if we don't have to.
          871|           if any (def: def.value._type or "" == "order") defs''.values
             |              ^
          872|           then sortProperties defs''.values

       … while evaluating the attribute 'values'
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/modules.nix:974:7:
          973|     in {
          974|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
          975|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/modules.nix:974:16:
          973|     in {
          974|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |                ^
          975|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/modules.nix:861:17:
          860|         # Process mkMerge and mkIf properties.
          861|         defs' = concatMap (m:
             |                 ^
          862|           map (value: { inherit (m) file; inherit value; }) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while calling anonymous lambda
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/modules.nix:861:28:
          860|         # Process mkMerge and mkIf properties.
          861|         defs' = concatMap (m:
             |                            ^
          862|           map (value: { inherit (m) file; inherit value; }) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while calling the 'map' builtin
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/modules.nix:862:11:
          861|         defs' = concatMap (m:
          862|           map (value: { inherit (m) file; inherit value; }) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |           ^
          863|         ) defs;

       … while evaluating definitions from `/nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/nixos/modules/system/activation/top-level.nix':

       … from call site
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/modules.nix:862:128:
          861|         defs' = concatMap (m:
          862|           map (value: { inherit (m) file; inherit value; }) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                ^
          863|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/modules.nix:933:25:
          932|   */
          933|   dischargeProperties = def:
             |                         ^
          934|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/modules.nix:934:5:
          933|   dischargeProperties = def:
          934|     if def._type or "" == "merge" then
             |     ^
          935|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/modules.nix:614:53:
          613|                 (n: value:
          614|                   [{ inherit (module) file; inherit value; }]
             |                                                     ^
          615|                 )

       … from call site
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/nixos/modules/system/activation/top-level.nix:74:10:
           73|     then throw "\nFailed assertions:\n${concatStringsSep "\n" (map (x: "- ${x}") failedAssertions)}"
           74|     else showWarnings config.warnings baseSystem;
             |          ^
           75|

       … while calling 'showWarnings'
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/trivial.nix:972:28:
          971|
          972|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                            ^
          973|

       … from call site
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/trivial.nix:972:33:
          971|
          972|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                                 ^
          973|

       … while calling 'foldr'
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/lists.nix:121:20:
          120|   */
          121|   foldr = op: nul: list:
             |                    ^
          122|     let

       … from call site
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/lists.nix:128:8:
          127|         else op (elemAt list n) (fold' (n + 1));
          128|     in fold' 0;
             |        ^
          129|

       … while calling 'fold''
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/lists.nix:124:15:
          123|       len = length list;
          124|       fold' = n:
             |               ^
          125|         if n == len

       … while evaluating a branch condition
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/lists.nix:125:9:
          124|       fold' = n:
          125|         if n == len
             |         ^
          126|         then nul

       … while calling the 'length' builtin
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/lists.nix:123:13:
          122|     let
          123|       len = length list;
             |             ^
          124|       fold' = n:

       … from call site
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/nixos/modules/system/activation/top-level.nix:74:23:
           73|     then throw "\nFailed assertions:\n${concatStringsSep "\n" (map (x: "- ${x}") failedAssertions)}"
           74|     else showWarnings config.warnings baseSystem;
             |                       ^
           75|

       … while calling anonymous lambda
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/attrsets.nix:1204:18:
         1203|         mapAttrs
         1204|           (name: value:
             |                  ^
         1205|             if isAttrs value && cond value

       … from call site
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/attrsets.nix:1207:18:
         1206|             then recurse (path ++ [ name ]) value
         1207|             else f (path ++ [ name ]) value);
             |                  ^
         1208|     in

       … while calling anonymous lambda
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/modules.nix:254:72:
          253|           # For definitions that have an associated option
          254|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          255|

       … while evaluating the attribute 'value'
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/modules.nix:846:9:
          845|     in warnDeprecation opt //
          846|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          847|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `warnings':

       (10 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/nixos/modules/system/boot/systemd.nix':

       … from call site
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/modules.nix:862:128:
          861|         defs' = concatMap (m:
          862|           map (value: { inherit (m) file; inherit value; }) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                ^
          863|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/modules.nix:933:25:
          932|   */
          933|   dischargeProperties = def:
             |                         ^
          934|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/modules.nix:934:5:
          933|   dischargeProperties = def:
          934|     if def._type or "" == "merge" then
             |     ^
          935|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/modules.nix:614:53:
          613|                 (n: value:
          614|                   [{ inherit (module) file; inherit value; }]
             |                                                     ^
          615|                 )

       … while calling the 'concatLists' builtin
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/nixos/modules/system/boot/systemd.nix:448:8:
          447|       mkMountNetOnlineWarns = typeStr: defs: lib.concatLists (map (m: mkOneNetOnlineWarn typeStr m.what m) defs);
          448|     in concatLists (
             |        ^
          449|       mapAttrsToList

       … while calling anonymous lambda
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/attrsets.nix:1095:10:
         1094|     attrs:
         1095|     map (name: f name attrs.${name}) (attrNames attrs);
             |          ^
         1096|

       … from call site
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/attrsets.nix:1095:16:
         1094|     attrs:
         1095|     map (name: f name attrs.${name}) (attrNames attrs);
             |                ^
         1096|

       … while calling anonymous lambda
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/nixos/modules/system/boot/systemd.nix:450:16:
          449|       mapAttrsToList
          450|         (name: service:
             |                ^
          451|           let

       … while calling the 'concatLists' builtin
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/nixos/modules/system/boot/systemd.nix:456:13:
          455|           in
          456|             concatLists [
             |             ^
          457|               (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))

       … from call site
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/nixos/modules/system/boot/systemd.nix:457:16:
          456|             concatLists [
          457|               (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))
             |                ^
          458|                 "Service '${name}.service' with 'Type=oneshot' cannot have 'Restart=always' or 'Restart=on-success'"

       … while calling 'optional'
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/lists.nix:784:20:
          783|   */
          784|   optional = cond: elem: if cond then [elem] else [];
             |                    ^
          785|

       … while evaluating a branch condition
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/lists.nix:784:26:
          783|   */
          784|   optional = cond: elem: if cond then [elem] else [];
             |                          ^
          785|

       … in the left operand of the AND (&&) operator
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/nixos/modules/system/boot/systemd.nix:457:44:
          456|             concatLists [
          457|               (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))
             |                                            ^
          458|                 "Service '${name}.service' with 'Type=oneshot' cannot have 'Restart=always' or 'Restart=on-success'"

       … from call site
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/nixos/modules/system/boot/systemd.nix:452:20:
          451|           let
          452|             type = service.serviceConfig.Type or "";
             |                    ^
          453|             restart = service.serviceConfig.Restart or "no";

       … while calling anonymous lambda
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/attrsets.nix:1204:18:
         1203|         mapAttrs
         1204|           (name: value:
             |                  ^
         1205|             if isAttrs value && cond value

       … from call site
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/attrsets.nix:1207:18:
         1206|             then recurse (path ++ [ name ]) value
         1207|             else f (path ++ [ name ]) value);
             |                  ^
         1208|     in

       … while calling anonymous lambda
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/modules.nix:254:72:
          253|           # For definitions that have an associated option
          254|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          255|

       … while evaluating the attribute 'value'
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/modules.nix:846:9:
          845|     in warnDeprecation opt //
          846|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          847|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `systemd.services.tor.serviceConfig':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/modules.nix:881:5:
          880|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          881|     mergedValue =
             |     ^
          882|       if isDefined then

       … from call site
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/modules.nix:883:59:
          882|       if isDefined then
          883|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
             |                                                           ^
          884|         else let allInvalid = filter (def: ! type.check def.value) defsFinal;

       … while calling anonymous lambda
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/types.nix:656:14:
          655|         # Non-lazy merge Function
          656|         loc: defs:
             |              ^
          657|           mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:

       … while calling the 'mapAttrs' builtin
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/types.nix:657:11:
          656|         loc: defs:
          657|           mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:
             |           ^
          658|               (mergeDefinitions (loc ++ [name]) elemType (defs)).optionalValue

       … from call site
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/types.nix:657:37:
          656|         loc: defs:
          657|           mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:
             |                                     ^
          658|               (mergeDefinitions (loc ++ [name]) elemType (defs)).optionalValue

       … while calling 'filterAttrs'
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/attrsets.nix:646:5:
          645|     pred:
          646|     set:
             |     ^
          647|     removeAttrs set (filter (name: ! pred name set.${name}) (attrNames set));

       … while calling the 'removeAttrs' builtin
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/attrsets.nix:647:5:
          646|     set:
          647|     removeAttrs set (filter (name: ! pred name set.${name}) (attrNames set));
             |     ^
          648|

       … while calling the 'filter' builtin
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/attrsets.nix:647:22:
          646|     set:
          647|     removeAttrs set (filter (name: ! pred name set.${name}) (attrNames set));
             |                      ^
          648|

       … while calling anonymous lambda
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/attrsets.nix:647:30:
          646|     set:
          647|     removeAttrs set (filter (name: ! pred name set.${name}) (attrNames set));
             |                              ^
          648|

       … in the argument of the not operator
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/attrsets.nix:647:38:
          646|     set:
          647|     removeAttrs set (filter (name: ! pred name set.${name}) (attrNames set));
             |                                      ^
          648|

       … from call site
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/attrsets.nix:647:38:
          646|     set:
          647|     removeAttrs set (filter (name: ! pred name set.${name}) (attrNames set));
             |                                      ^
          648|

       … while calling anonymous lambda
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/types.nix:657:53:
          656|         loc: defs:
          657|           mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:
             |                                                     ^
          658|               (mergeDefinitions (loc ++ [name]) elemType (defs)).optionalValue

       … from call site
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/attrsets.nix:647:48:
          646|     set:
          647|     removeAttrs set (filter (name: ! pred name set.${name}) (attrNames set));
             |                                                ^
          648|

       … while calling anonymous lambda
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/types.nix:657:88:
          656|         loc: defs:
          657|           mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:
             |                                                                                        ^
          658|               (mergeDefinitions (loc ++ [name]) elemType (defs)).optionalValue

       … while evaluating the attribute 'optionalValue'
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/modules.nix:893:5:
          892|
          893|     optionalValue =
             |     ^
          894|       if isDefined then { value = mergedValue; }

       … while evaluating a branch condition
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/modules.nix:894:7:
          893|     optionalValue =
          894|       if isDefined then { value = mergedValue; }
             |       ^
          895|       else {};

       (8 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/nixos/modules/services/security/tor.nix':

       … from call site
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/modules.nix:862:128:
          861|         defs' = concatMap (m:
          862|           map (value: { inherit (m) file; inherit value; }) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                ^
          863|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/modules.nix:933:25:
          932|   */
          933|   dischargeProperties = def:
             |                         ^
          934|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/modules.nix:934:5:
          933|   dischargeProperties = def:
          934|     if def._type or "" == "merge" then
             |     ^
          935|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/types.nix:608:71:
          607|       # Push down position info.
          608|       pushPositions = map (def: mapAttrs (n: v: { inherit (def) file; value = v; }) def.value);
             |                                                                       ^
          609|       binOp = lhs: rhs:

       … from call site
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/nixos/modules/services/security/tor.nix:1417:41:
         1416|           ];
         1417|         AmbientCapabilities = [ "" ] ++ lib.optional bindsPrivilegedPort "CAP_NET_BIND_SERVICE";
             |                                         ^
         1418|         CapabilityBoundingSet = [ "" ] ++ lib.optional bindsPrivilegedPort "CAP_NET_BIND_SERVICE";

       … while calling 'optional'
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/lists.nix:784:20:
          783|   */
          784|   optional = cond: elem: if cond then [elem] else [];
             |                    ^
          785|

       … while evaluating a branch condition
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/lib/lists.nix:784:26:
          783|   */
          784|   optional = cond: elem: if cond then [elem] else [];
             |                          ^
          785|

       … while calling the 'any' builtin
         at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/nixos/modules/services/security/tor.nix:18:5:
           17|   bindsPrivilegedPort =
           18|     any
             |     ^
           19|       (

       error: undefined variable 'flatten'
       at /nix/store/4m1xvz8s6mxa3x2gqbfxkxkwzvr0amzg-source/nixos/modules/services/security/tor.nix:32:8:
           31|       )
           32|       (flatten [
             |        ^
           33|         cfg.settings.ORPort
```
## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.7, NixOS, 25.05 (Warbler), 25.05.20241231.9b07371`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/9vw5cggd0rm9l86ppsb8afd9p2f21636-source`

## Notify maintainers

@thoughtpolice @joachifm @prusnak

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369847
