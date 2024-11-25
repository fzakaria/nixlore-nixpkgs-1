From: "futu2" <futu2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixos-rebuild fail: error: 'buf-language-server' was removed as its development has moved to the 'buf' package
Date: Mon, 25 Nov 2024 08:10:13 +0000
Message-ID: <358914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358914
X-GitHub-Login: futu2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
nixos-rebuild switch after running nix flake update
## Steps To Reproduce

Steps to reproduce the behavior:

1. nix flake update
2. nixos-rebuild switch --flake .#xxxx

## Expected behavior

success as usual

## Screenshots

## Additional context

## Metadata

log of `nixos-rebuild switch --flake .#xxxx --show-trace`
```nix
building the system configuration...
error:
       … while calling anonymous lambda
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/attrsets.nix:1570:24:
         1569|     let f = attrPath:
         1570|       zipAttrsWith (n: values:
             |                        ^
         1571|         let here = attrPath ++ [n]; in

       … while calling the 'head' builtin
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/attrsets.nix:1574:11:
         1573|         || pred here (elemAt values 1) (head values) then
         1574|           head values
             |           ^
         1575|         else

       … while calling anonymous lambda
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/attrsets.nix:1204:18:
         1203|         mapAttrs
         1204|           (name: value:
             |                  ^
         1205|             if isAttrs value && cond value

       … from call site
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/attrsets.nix:1207:18:
         1206|             then recurse (path ++ [ name ]) value
         1207|             else f (path ++ [ name ]) value);
             |                  ^
         1208|     in

       … while calling anonymous lambda
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:254:72:
          253|           # For definitions that have an associated option
          254|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          255|

       … while evaluating the attribute 'value'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:816:9:
          815|     in warnDeprecation opt //
          816|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          817|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:851:5:
          850|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          851|     mergedValue =
             |     ^
          852|       if isDefined then

       … while evaluating a branch condition
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:852:7:
          851|     mergedValue =
          852|       if isDefined then
             |       ^
          853|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal

       … while evaluating the attribute 'values'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:845:9:
          844|       in {
          845|         values = defs''';
             |         ^
          846|         inherit (defs'') highestPrio;

       … while evaluating a branch condition
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:841:11:
          840|           # Avoid sorting if we don't have to.
          841|           if any (def: def.value._type or "" == "order") defs''.values
             |           ^
          842|           then sortProperties defs''.values

       … while calling the 'any' builtin
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:841:14:
          840|           # Avoid sorting if we don't have to.
          841|           if any (def: def.value._type or "" == "order") defs''.values
             |              ^
          842|           then sortProperties defs''.values

       … while evaluating the attribute 'values'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:944:7:
          943|     in {
          944|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
          945|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:944:16:
          943|     in {
          944|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |                ^
          945|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:831:17:
          830|         # Process mkMerge and mkIf properties.
          831|         defs' = concatMap (m:
             |                 ^
          832|           map (value: { inherit (m) file; inherit value; }) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while calling anonymous lambda
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:831:28:
          830|         # Process mkMerge and mkIf properties.
          831|         defs' = concatMap (m:
             |                            ^
          832|           map (value: { inherit (m) file; inherit value; }) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while calling the 'map' builtin
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:832:11:
          831|         defs' = concatMap (m:
          832|           map (value: { inherit (m) file; inherit value; }) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |           ^
          833|         ) defs;

       … while evaluating definitions from `/nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/nixos/modules/system/activation/top-level.nix':

       … from call site
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:832:128:
          831|         defs' = concatMap (m:
          832|           map (value: { inherit (m) file; inherit value; }) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                ^
          833|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:903:25:
          902|   */
          903|   dischargeProperties = def:
             |                         ^
          904|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:904:5:
          903|   dischargeProperties = def:
          904|     if def._type or "" == "merge" then
             |     ^
          905|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:614:53:
          613|                 (n: value:
          614|                   [{ inherit (module) file; inherit value; }]
             |                                                     ^
          615|                 )

       … from call site
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/nixos/modules/system/activation/top-level.nix:74:10:
           73|     then throw "\nFailed assertions:\n${concatStringsSep "\n" (map (x: "- ${x}") failedAssertions)}"
           74|     else showWarnings config.warnings baseSystem;
             |          ^
           75|

       … while calling 'showWarnings'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/trivial.nix:938:28:
          937|
          938|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                            ^
          939|

       … from call site
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/trivial.nix:938:33:
          937|
          938|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                                 ^
          939|

       … while calling 'foldr'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/lists.nix:121:20:
          120|   */
          121|   foldr = op: nul: list:
             |                    ^
          122|     let

       … from call site
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/lists.nix:128:8:
          127|         else op (elemAt list n) (fold' (n + 1));
          128|     in fold' 0;
             |        ^
          129|

       … while calling 'fold''
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/lists.nix:124:15:
          123|       len = length list;
          124|       fold' = n:
             |               ^
          125|         if n == len

       … from call site
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/nixos/modules/system/activation/top-level.nix:54:16:
           53|   # makes it bootable. See `activatable-system.nix`.
           54|   baseSystem = pkgs.stdenvNoCC.mkDerivation ({
             |                ^
           55|     name = "nixos-system-${config.system.name}-${config.system.nixos.label}";

       … while calling 'mkDerivation'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/pkgs/stdenv/generic/make-derivation.nix:64:5:
           63|   mkDerivation =
           64|     fnOrAttrs:
             |     ^
           65|       if builtins.isFunction fnOrAttrs

       … while evaluating a branch condition
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/pkgs/stdenv/generic/make-derivation.nix:65:7:
           64|     fnOrAttrs:
           65|       if builtins.isFunction fnOrAttrs
             |       ^
           66|       then makeDerivationExtensible fnOrAttrs

       … while calling the 'isFunction' builtin
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/pkgs/stdenv/generic/make-derivation.nix:65:10:
           64|     fnOrAttrs:
           65|       if builtins.isFunction fnOrAttrs
             |          ^
           66|       then makeDerivationExtensible fnOrAttrs

       … in the right operand of the update (//) operator
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/nixos/modules/system/activation/top-level.nix:66:5:
           65|     inherit (config.system) extraDependencies;
           66|   } // config.system.systemBuilderArgs);
             |     ^
           67|

       … from call site
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/nixos/modules/system/activation/top-level.nix:66:8:
           65|     inherit (config.system) extraDependencies;
           66|   } // config.system.systemBuilderArgs);
             |        ^
           67|

       … while calling anonymous lambda
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/attrsets.nix:1204:18:
         1203|         mapAttrs
         1204|           (name: value:
             |                  ^
         1205|             if isAttrs value && cond value

       … from call site
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/attrsets.nix:1207:18:
         1206|             then recurse (path ++ [ name ]) value
         1207|             else f (path ++ [ name ]) value);
             |                  ^
         1208|     in

       … while calling anonymous lambda
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:254:72:
          253|           # For definitions that have an associated option
          254|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          255|

       … while evaluating the attribute 'value'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:816:9:
          815|     in warnDeprecation opt //
          816|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          817|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.systemBuilderArgs':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:851:5:
          850|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          851|     mergedValue =
             |     ^
          852|       if isDefined then

       … from call site
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:853:59:
          852|       if isDefined then
          853|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
             |                                                           ^
          854|         else let allInvalid = filter (def: ! type.check def.value) defsFinal;

       … while calling 'merge'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/types.nix:576:20:
          575|       check = isAttrs;
          576|       merge = loc: defs:
             |                    ^
          577|         mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:

       … while calling the 'mapAttrs' builtin
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/types.nix:577:9:
          576|       merge = loc: defs:
          577|         mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:
             |         ^
          578|             (mergeDefinitions (loc ++ [name]) elemType defs).optionalValue

       … from call site
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/types.nix:577:35:
          576|       merge = loc: defs:
          577|         mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:
             |                                   ^
          578|             (mergeDefinitions (loc ++ [name]) elemType defs).optionalValue

       … while calling 'filterAttrs'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/attrsets.nix:646:5:
          645|     pred:
          646|     set:
             |     ^
          647|     removeAttrs set (filter (name: ! pred name set.${name}) (attrNames set));

       … while calling the 'removeAttrs' builtin
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/attrsets.nix:647:5:
          646|     set:
          647|     removeAttrs set (filter (name: ! pred name set.${name}) (attrNames set));
             |     ^
          648|

       … while calling the 'filter' builtin
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/attrsets.nix:647:22:
          646|     set:
          647|     removeAttrs set (filter (name: ! pred name set.${name}) (attrNames set));
             |                      ^
          648|

       … while calling anonymous lambda
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/attrsets.nix:647:30:
          646|     set:
          647|     removeAttrs set (filter (name: ! pred name set.${name}) (attrNames set));
             |                              ^
          648|

       … in the argument of the not operator
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/attrsets.nix:647:38:
          646|     set:
          647|     removeAttrs set (filter (name: ! pred name set.${name}) (attrNames set));
             |                                      ^
          648|

       … from call site
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/attrsets.nix:647:38:
          646|     set:
          647|     removeAttrs set (filter (name: ! pred name set.${name}) (attrNames set));
             |                                      ^
          648|

       … while calling anonymous lambda
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/types.nix:577:51:
          576|       merge = loc: defs:
          577|         mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:
             |                                                   ^
          578|             (mergeDefinitions (loc ++ [name]) elemType defs).optionalValue

       … from call site
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/attrsets.nix:647:48:
          646|     set:
          647|     removeAttrs set (filter (name: ! pred name set.${name}) (attrNames set));
             |                                                ^
          648|

       … while calling anonymous lambda
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/types.nix:577:86:
          576|       merge = loc: defs:
          577|         mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:
             |                                                                                      ^
          578|             (mergeDefinitions (loc ++ [name]) elemType defs).optionalValue

       … while evaluating the attribute 'optionalValue'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:863:5:
          862|
          863|     optionalValue =
             |     ^
          864|       if isDefined then { value = mergedValue; }

       … while evaluating a branch condition
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:864:7:
          863|     optionalValue =
          864|       if isDefined then { value = mergedValue; }
             |       ^
          865|       else {};

       (8 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/nixos/modules/system/activation/activatable-system.nix':

       … from call site
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:832:128:
          831|         defs' = concatMap (m:
          832|           map (value: { inherit (m) file; inherit value; }) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                ^
          833|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:903:25:
          902|   */
          903|   dischargeProperties = def:
             |                         ^
          904|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:904:5:
          903|   dischargeProperties = def:
          904|     if def._type or "" == "merge" then
             |     ^
          905|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/types.nix:581:60:
          580|           # Push down position info.
          581|           (map (def: mapAttrs (n: v: { inherit (def) file; value = v; }) def.value) defs)));
             |                                                            ^
          582|       emptyValue = { value = {}; };

       … while evaluating the attribute 'system.activationScripts.script'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/nixos/modules/system/activation/activation-script.nix:135:9:
          134|       apply = set: set // {
          135|         script = systemActivationScript set false;
             |         ^
          136|       };

       … from call site
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/nixos/modules/system/activation/activation-script.nix:135:18:
          134|       apply = set: set // {
          135|         script = systemActivationScript set false;
             |                  ^
          136|       };

       … while calling 'systemActivationScript'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/nixos/modules/system/activation/activation-script.nix:20:33:
           19|
           20|   systemActivationScript = set: onlyDry: let
             |                                 ^
           21|     set' = mapAttrs (_: v: if isString v then (noDepEntry v) // { supportsDryActivation = false; } else v) set;

       … from call site
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/nixos/modules/system/activation/activation-script.nix:51:9:
           50|
           51|       ${textClosureMap id (withDrySnippets) (attrNames withDrySnippets)}
             |         ^
           52|

       … while calling 'textClosureMap'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/strings-with-deps.nix:75:35:
           74|
           75|   textClosureMap = f: predefined: names:
             |                                   ^
           76|     concatStringsSep "\n" (map f (textClosureList predefined names));

       … while calling the 'concatStringsSep' builtin
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/strings-with-deps.nix:76:5:
           75|   textClosureMap = f: predefined: names:
           76|     concatStringsSep "\n" (map f (textClosureList predefined names));
             |     ^
           77|

       … while calling 'id'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/trivial.nix:39:8:
           38|   */
           39|   id = x: x;
             |        ^
           40|

       … while evaluating the attribute 'text'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/nixos/modules/system/activation/activation-script.nix:9:5:
            8|   addAttributeName = mapAttrs (a: v: v // {
            9|     text = ''
             |     ^
           10|       #### Activation script snippet ${a}:

       … from call site
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/nixos/modules/system/activation/activation-script.nix:12:9:
           11|       _localstatus=0
           12|       ${v.text}
             |         ^
           13|

       … while calling anonymous lambda
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/attrsets.nix:1204:18:
         1203|         mapAttrs
         1204|           (name: value:
             |                  ^
         1205|             if isAttrs value && cond value

       … from call site
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/attrsets.nix:1207:18:
         1206|             then recurse (path ++ [ name ]) value
         1207|             else f (path ++ [ name ]) value);
             |                  ^
         1208|     in

       … while calling anonymous lambda
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:254:72:
          253|           # For definitions that have an associated option
          254|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          255|

       … while evaluating the attribute 'value'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:816:9:
          815|     in warnDeprecation opt //
          816|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          817|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.activationScripts.etc.text':

       (10 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/nixos/modules/system/etc/etc-activation.nix':

       … from call site
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:832:128:
          831|         defs' = concatMap (m:
          832|           map (value: { inherit (m) file; inherit value; }) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                ^
          833|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:903:25:
          902|   */
          903|   dischargeProperties = def:
             |                         ^
          904|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:904:5:
          903|   dischargeProperties = def:
          904|     if def._type or "" == "merge" then
             |     ^
          905|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:614:53:
          613|                 (n: value:
          614|                   [{ inherit (module) file; inherit value; }]
             |                                                     ^
          615|                 )

       … from call site
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/nixos/modules/system/etc/etc-activation.nix:11:46:
           10|       system.activationScripts.etc =
           11|         lib.stringAfter [ "users" "groups" ] config.system.build.etcActivationCommands;
             |                                              ^
           12|     }

       … while calling anonymous lambda
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/attrsets.nix:1570:24:
         1569|     let f = attrPath:
         1570|       zipAttrsWith (n: values:
             |                        ^
         1571|         let here = attrPath ++ [n]; in

       … while calling the 'head' builtin
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/attrsets.nix:1574:11:
         1573|         || pred here (elemAt values 1) (head values) then
         1574|           head values
             |           ^
         1575|         else

       … while calling anonymous lambda
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/types.nix:601:29:
          600|       merge = loc: defs:
          601|         zipAttrsWith (name: defs:
             |                             ^
          602|           let merged = mergeDefinitions (loc ++ [name]) elemType defs;

       … while evaluating the attribute 'optionalValue.value'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:863:5:
          862|
          863|     optionalValue =
             |     ^
          864|       if isDefined then { value = mergedValue; }

       (9 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/nixos/modules/system/etc/etc.nix':

       … from call site
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:832:128:
          831|         defs' = concatMap (m:
          832|           map (value: { inherit (m) file; inherit value; }) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                ^
          833|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:903:25:
          902|   */
          903|   dischargeProperties = def:
             |                         ^
          904|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:904:5:
          903|   dischargeProperties = def:
          904|     if def._type or "" == "merge" then
             |     ^
          905|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/types.nix:607:58:
          606|         # Push down position info.
          607|         (map (def: mapAttrs (n: v: { inherit (def) file; value = v; }) def.value) defs);
             |                                                          ^
          608|       emptyValue = { value = {}; };

       … from call site
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/attrsets.nix:273:39:
          272|         then value
          273|         else { ${elemAt attrPath n} = atDepth (n + 1); };
             |                                       ^
          274|     in atDepth 0;

       … while calling 'atDepth'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/attrsets.nix:270:17:
          269|       len = length attrPath;
          270|       atDepth = n:
             |                 ^
          271|         if n == len

       … while evaluating the attribute 'value'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:614:53:
          613|                 (n: value:
          614|                   [{ inherit (module) file; inherit value; }]
             |                                                     ^
          615|                 )

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:44:19:
           43|       value = commonAttrs // {
           44|         outPath = builtins.getAttr outputName strict;
             |                   ^
           45|         drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'etc'
         whose name attribute is located at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'buildCommand' of derivation 'etc'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/pkgs/build-support/trivial-builders/default.nix:59:17:
           58|         enableParallelBuilding = true;
           59|         inherit buildCommand name;
             |                 ^
           60|         passAsFile = [ "buildCommand" ]

       … from call site
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/nixos/modules/system/etc/etc.nix:50:7:
           49|     mkdir -p "$out/etc"
           50|     ${lib.concatMapStringsSep "\n" (etcEntry: lib.escapeShellArgs [
             |       ^
           51|       "makeEtcEntry"

       … while calling 'concatMapStringsSep'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/strings.nix:232:5:
          231|     f:
          232|     list: concatStringsSep sep (map f list);
             |     ^
          233|

       … while calling the 'concatStringsSep' builtin
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/strings.nix:232:11:
          231|     f:
          232|     list: concatStringsSep sep (map f list);
             |           ^
          233|

       … while calling anonymous lambda
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/nixos/modules/system/etc/etc.nix:50:37:
           49|     mkdir -p "$out/etc"
           50|     ${lib.concatMapStringsSep "\n" (etcEntry: lib.escapeShellArgs [
             |                                     ^
           51|       "makeEtcEntry"

       … from call site
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/nixos/modules/system/etc/etc.nix:50:47:
           49|     mkdir -p "$out/etc"
           50|     ${lib.concatMapStringsSep "\n" (etcEntry: lib.escapeShellArgs [
             |                                               ^
           51|       "makeEtcEntry"

       … while calling 'concatMapStringsSep'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/strings.nix:232:5:
          231|     f:
          232|     list: concatStringsSep sep (map f list);
             |     ^
          233|

       … while calling the 'concatStringsSep' builtin
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/strings.nix:232:11:
          231|     f:
          232|     list: concatStringsSep sep (map f list);
             |           ^
          233|

       … while calling 'escapeShellArg'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/strings.nix:1056:20:
         1055|   */
         1056|   escapeShellArg = arg:
             |                    ^
         1057|     let

       … while evaluating a branch condition
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/strings.nix:1060:7:
         1059|     in
         1060|       if match "[[:alnum:],._+:@%/-]+" string == null
             |       ^
         1061|       then "'${replaceStrings ["'"] ["'\\''"] string}'"

       … while calling the 'match' builtin
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/strings.nix:1060:10:
         1059|     in
         1060|       if match "[[:alnum:],._+:@%/-]+" string == null
             |          ^
         1061|       then "'${replaceStrings ["'"] ["'\\''"] string}'"

       … while evaluating the second argument passed to builtins.match

       … while calling the 'toString' builtin
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/strings.nix:1058:16:
         1057|     let
         1058|       string = toString arg;
             |                ^
         1059|     in

       … from call site
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/nixos/modules/system/etc/etc.nix:53:10:
           52|       # Force local source paths to be added to the store
           53|       "${etcEntry.source}"
             |          ^
           54|       etcEntry.target

       … while calling anonymous lambda
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/attrsets.nix:1204:18:
         1203|         mapAttrs
         1204|           (name: value:
             |                  ^
         1205|             if isAttrs value && cond value

       … from call site
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/attrsets.nix:1207:18:
         1206|             then recurse (path ++ [ name ]) value
         1207|             else f (path ++ [ name ]) value);
             |                  ^
         1208|     in

       … while calling anonymous lambda
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:254:72:
          253|           # For definitions that have an associated option
          254|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          255|

       … while evaluating the attribute 'value'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:816:9:
          815|     in warnDeprecation opt //
          816|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          817|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `environment.etc.dbus-1.source':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:851:5:
          850|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          851|     mergedValue =
             |     ^
          852|       if isDefined then

       … while evaluating a branch condition
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:853:9:
          852|       if isDefined then
          853|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
             |         ^
          854|         else let allInvalid = filter (def: ! type.check def.value) defsFinal;

       … while calling the 'all' builtin
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:853:12:
          852|       if isDefined then
          853|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
             |            ^
          854|         else let allInvalid = filter (def: ! type.check def.value) defsFinal;

       … while calling anonymous lambda
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:853:17:
          852|       if isDefined then
          853|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
             |                 ^
          854|         else let allInvalid = filter (def: ! type.check def.value) defsFinal;

       … from call site
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:853:22:
          852|       if isDefined then
          853|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
             |                      ^
          854|         else let allInvalid = filter (def: ! type.check def.value) defsFinal;

       … while calling 'check'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/types.nix:528:15:
          527|       descriptionClass = "noun";
          528|       check = x: isStringLike x && builtins.substring 0 1 (toString x) == "/";
             |               ^
          529|       merge = mergeEqualOption;

       … in the right operand of the AND (&&) operator
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/types.nix:528:33:
          527|       descriptionClass = "noun";
          528|       check = x: isStringLike x && builtins.substring 0 1 (toString x) == "/";
             |                                 ^
          529|       merge = mergeEqualOption;

       … while calling the 'substring' builtin
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/types.nix:528:36:
          527|       descriptionClass = "noun";
          528|       check = x: isStringLike x && builtins.substring 0 1 (toString x) == "/";
             |                                    ^
          529|       merge = mergeEqualOption;

       … while calling the 'toString' builtin
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/types.nix:528:60:
          527|       descriptionClass = "noun";
          528|       check = x: isStringLike x && builtins.substring 0 1 (toString x) == "/";
             |                                                            ^
          529|       merge = mergeEqualOption;

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:44:19:
           43|       value = commonAttrs // {
           44|         outPath = builtins.getAttr outputName strict;
             |                   ^
           45|         drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'dbus-1'
         whose name attribute is located at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'serviceDirectories' of derivation 'dbus-1'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/pkgs/development/libraries/dbus/make-dbus-conf.nix:17:13:
           16|   {
           17|     inherit serviceDirectories suidHelper apparmor;
             |             ^
           18|     preferLocalBuild = true;

       … while calling anonymous lambda
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/types.nix:546:14:
          545|       merge = loc: defs:
          546|         map (x: x.value) (filter (x: x ? value) (concatLists (imap1 (n: def:
             |              ^
          547|           imap1 (m: def':

       … while evaluating the attribute 'value'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:864:27:
          863|     optionalValue =
          864|       if isDefined then { value = mergedValue; }
             |                           ^
          865|       else {};

       (10 duplicate frames omitted)

       … while evaluating derivation 'system-path'
         whose name attribute is located at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'passAsFile' of derivation 'system-path'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/pkgs/build-support/trivial-builders/default.nix:60:9:
           59|         inherit buildCommand name;
           60|         passAsFile = [ "buildCommand" ]
             |         ^
           61|           ++ (derivationArgs.passAsFile or [ ]);

       … while evaluating the attribute 'passAsFile'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/pkgs/build-support/buildenv/default.nix:87:5:
           86|     # XXX: The size is somewhat arbitrary
           87|     passAsFile = if builtins.stringLength pkgs >= 128*1024 then [ "pkgs" ] else [ ];
             |     ^
           88|   }

       … while evaluating a branch condition
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/pkgs/build-support/buildenv/default.nix:87:18:
           86|     # XXX: The size is somewhat arbitrary
           87|     passAsFile = if builtins.stringLength pkgs >= 128*1024 then [ "pkgs" ] else [ ];
             |                  ^
           88|   }

       … in the argument of the not operator
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/pkgs/build-support/buildenv/default.nix:87:48:
           86|     # XXX: The size is somewhat arbitrary
           87|     passAsFile = if builtins.stringLength pkgs >= 128*1024 then [ "pkgs" ] else [ ];
             |                                                ^
           88|   }

       … while calling the 'lessThan' builtin
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/pkgs/build-support/buildenv/default.nix:87:48:
           86|     # XXX: The size is somewhat arbitrary
           87|     passAsFile = if builtins.stringLength pkgs >= 128*1024 then [ "pkgs" ] else [ ];
             |                                                ^
           88|   }

       … while calling the 'stringLength' builtin
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/pkgs/build-support/buildenv/default.nix:87:21:
           86|     # XXX: The size is somewhat arbitrary
           87|     passAsFile = if builtins.stringLength pkgs >= 128*1024 then [ "pkgs" ] else [ ];
             |                     ^
           88|   }

       … while calling the 'toJSON' builtin
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/pkgs/build-support/buildenv/default.nix:82:12:
           81|             nativeBuildInputs buildInputs;
           82|     pkgs = builtins.toJSON chosenOutputs;
             |            ^
           83|     extraPathsFrom = lib.optional includeClosures (writeClosure pathsForClosure);

       … while evaluating list element at index 36

       … while evaluating attribute 'paths'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/pkgs/build-support/buildenv/default.nix:57:5:
           56|   chosenOutputs = map (drv: {
           57|     paths =
             |     ^
           58|       # First add the usual output(s): respect if user has chosen explicitly,

       … while evaluating list element at index 0
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/pkgs/build-support/buildenv/default.nix:57:5:
           56|   chosenOutputs = map (drv: {
           57|     paths =
             |     ^
           58|       # First add the usual output(s): respect if user has chosen explicitly,

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:44:19:
           43|       value = commonAttrs // {
           44|         outPath = builtins.getAttr outputName strict;
             |                   ^
           45|         drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'nixvim'
         whose name attribute is located at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'paths' of derivation 'nixvim'
         at /nix/store/86sjp76m3jd3ffmj0zdh5x15szrvavzi-source/wrappers/standalone.nix:34:7:
           33|       name = "nixvim";
           34|       paths = [
             |       ^
           35|         build.package

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:44:19:
           43|       value = commonAttrs // {
           44|         outPath = builtins.getAttr outputName strict;
             |                   ^
           45|         drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'nixvim-configuration-reference-manpage'
         whose name attribute is located at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'buildCommand' of derivation 'nixvim-configuration-reference-manpage'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/pkgs/build-support/trivial-builders/default.nix:59:17:
           58|         enableParallelBuilding = true;
           59|         inherit buildCommand name;
             |                 ^
           60|         passAsFile = [ "buildCommand" ]

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:44:19:
           43|       value = commonAttrs // {
           44|         outPath = builtins.getAttr outputName strict;
             |                   ^
           45|         drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'options.json'
         whose name attribute is located at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'options' of derivation 'options.json'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/nixos/lib/make-options-doc/default.nix:198:7:
          197|       ];
          198|       options = builtins.toFile "options.json"
             |       ^
          199|         (builtins.unsafeDiscardStringContext (builtins.toJSON optionsNix));

       … while calling the 'toFile' builtin
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/nixos/lib/make-options-doc/default.nix:198:17:
          197|       ];
          198|       options = builtins.toFile "options.json"
             |                 ^
          199|         (builtins.unsafeDiscardStringContext (builtins.toJSON optionsNix));

       … while evaluating the second argument passed to builtins.toFile

       … while calling the 'unsafeDiscardStringContext' builtin
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/nixos/lib/make-options-doc/default.nix:199:10:
          198|       options = builtins.toFile "options.json"
          199|         (builtins.unsafeDiscardStringContext (builtins.toJSON optionsNix));
             |          ^
          200|       # merge with an empty set if baseOptionsJSON is null to run markdown

       … while calling the 'toJSON' builtin
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/nixos/lib/make-options-doc/default.nix:199:47:
          198|       options = builtins.toFile "options.json"
          199|         (builtins.unsafeDiscardStringContext (builtins.toJSON optionsNix));
             |                                               ^
          200|       # merge with an empty set if baseOptionsJSON is null to run markdown

       … while evaluating attribute '"plugins.lsp.servers.bufls.cmd"'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/nixos/lib/make-options-doc/default.nix:167:63:
          166|
          167|   optionsNix = builtins.listToAttrs (map (o: { name = o.name; value = removeAttrs o ["name" "visible" "internal"]; }) optionsList);
             |                                                               ^
          168|

       … while evaluating attribute 'default'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/options.nix:344:11:
          343|         // optionalAttrs (opt ? defaultText || opt ? default) {
          344|           default =
             |           ^
          345|             builtins.addErrorContext "while evaluating the ${if opt?defaultText then "defaultText" else "default value"} of option `${name}`" (

       … while evaluating the default value of option `plugins.lsp.servers.bufls.cmd`

       … from call site
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/options.nix:346:15:
          345|             builtins.addErrorContext "while evaluating the ${if opt?defaultText then "defaultText" else "default value"} of option `${name}`" (
          346|               renderOptionValue (opt.defaultText or opt.default)
             |               ^
          347|             );

       … while calling 'renderOptionValue'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/options.nix:383:23:
          382|   */
          383|   renderOptionValue = v:
             |                       ^
          384|     if v ? _type && v ? text then v

       … while evaluating a branch condition
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/options.nix:384:5:
          383|   renderOptionValue = v:
          384|     if v ? _type && v ? text then v
             |     ^
          385|     else literalExpression (lib.generators.toPretty {

       … in the left operand of the AND (&&) operator
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/options.nix:384:18:
          383|   renderOptionValue = v:
          384|     if v ? _type && v ? text then v
             |                  ^
          385|     else literalExpression (lib.generators.toPretty {

       … while evaluating the attribute 'default'
         at /nix/store/86sjp76m3jd3ffmj0zdh5x15szrvavzi-source/plugins/lsp/language-servers/_mk-lsp.nix:69:9:
           68|         type = with types; nullOr (listOf str);
           69|         default =
             |         ^
           70|           # TODO: do we really only want the default `cmd` when `package` is non-null?

       … while evaluating a branch condition
         at /nix/store/86sjp76m3jd3ffmj0zdh5x15szrvavzi-source/plugins/lsp/language-servers/_mk-lsp.nix:71:11:
           70|           # TODO: do we really only want the default `cmd` when `package` is non-null?
           71|           if !(opt.package.isDefined or false) then
             |           ^
           72|             null

       … in the argument of the not operator
         at /nix/store/86sjp76m3jd3ffmj0zdh5x15szrvavzi-source/plugins/lsp/language-servers/_mk-lsp.nix:71:16:
           70|           # TODO: do we really only want the default `cmd` when `package` is non-null?
           71|           if !(opt.package.isDefined or false) then
             |                ^
           72|             null

       … while evaluating the attribute 'package.isDefined'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:821:23:
          820|         definitionsWithLocations = res.defsFinal;
          821|         inherit (res) isDefined;
             |                       ^
          822|         # This allows options to be correctly displayed using `${options.path.to.it}`

       … while evaluating the attribute 'isDefined'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:861:5:
          860|
          861|     isDefined = defsFinal != [];
             |     ^
          862|

       … while evaluating the attribute 'values'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:845:9:
          844|       in {
          845|         values = defs''';
             |         ^
          846|         inherit (defs'') highestPrio;

       … while evaluating a branch condition
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:841:11:
          840|           # Avoid sorting if we don't have to.
          841|           if any (def: def.value._type or "" == "order") defs''.values
             |           ^
          842|           then sortProperties defs''.values

       … while calling the 'any' builtin
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:841:14:
          840|           # Avoid sorting if we don't have to.
          841|           if any (def: def.value._type or "" == "order") defs''.values
             |              ^
          842|           then sortProperties defs''.values

       … while calling anonymous lambda
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:841:19:
          840|           # Avoid sorting if we don't have to.
          841|           if any (def: def.value._type or "" == "order") defs''.values
             |                   ^
          842|           then sortProperties defs''.values

       … while evaluating the attribute 'value._type'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:942:73:
          941|       highestPrio = foldl' (prio: def: min (getPrio def) prio) 9999 defs;
          942|       strip = def: if def.value._type or "" == "override" then def // { value = def.value.content; } else def;
             |                                                                         ^
          943|     in {

       … while evaluating the attribute 'value.content'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/modules.nix:1023:24:
         1022|     { _type = "override";
         1023|       inherit priority content;
             |                        ^
         1024|     };

       … while evaluating the attribute 'default'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/options.nix:209:11:
          208|         defaults = if default != null then {
          209|           default = defaultValue;
             |           ^
          210|           defaultText = literalExpression ("${pkgsText}." + defaultText);

       … from call site
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/options.nix:206:24:
          205|         defaultText = concatStringsSep "." default';
          206|         defaultValue = attrByPath default'
             |                        ^
          207|           (throw "${defaultText} cannot be found in ${pkgsText}") pkgs;

       … while calling 'attrByPath'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/attrsets.nix:68:5:
           67|     default:
           68|     set:
             |     ^
           69|     let

       … from call site
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/attrsets.nix:82:7:
           81|     in
           82|       attrByPath' 0 set;
             |       ^
           83|

       … while calling 'attrByPath''
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/attrsets.nix:71:24:
           70|       lenAttrPath = length attrPath;
           71|       attrByPath' = n: s: (
             |                        ^
           72|         if n == lenAttrPath then s

       … from call site
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/attrsets.nix:77:31:
           76|           in
           77|           if s ? ${attr} then attrByPath' (n + 1) s.${attr}
             |                               ^
           78|           else default

       … while calling 'attrByPath''
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/attrsets.nix:71:24:
           70|       lenAttrPath = length attrPath;
           71|       attrByPath' = n: s: (
             |                        ^
           72|         if n == lenAttrPath then s

       … from call site
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/attrsets.nix:77:51:
           76|           in
           77|           if s ? ${attr} then attrByPath' (n + 1) s.${attr}
             |                                                   ^
           78|           else default

       … while calling anonymous lambda
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/pkgs/top-level/aliases.nix:51:11:
           50|     lib.mapAttrs
           51|       (n: alias:
             |           ^
           52|         removeDistribute

       … from call site
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/pkgs/top-level/aliases.nix:52:9:
           51|       (n: alias:
           52|         removeDistribute
             |         ^
           53|           (removeRecurseForDerivations

       … while calling 'removeDistribute'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/pkgs/top-level/aliases.nix:32:22:
           31|   # sets from building on Hydra.
           32|   removeDistribute = alias:
             |                      ^
           33|     if lib.isDerivation alias then

       … while evaluating a branch condition
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/pkgs/top-level/aliases.nix:33:5:
           32|   removeDistribute = alias:
           33|     if lib.isDerivation alias then
             |     ^
           34|       lib.dontDistribute alias

       … from call site
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/pkgs/top-level/aliases.nix:33:8:
           32|   removeDistribute = alias:
           33|     if lib.isDerivation alias then
             |        ^
           34|       lib.dontDistribute alias

       … while calling 'isDerivation'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/lib/attrsets.nix:1282:5:
         1281|   isDerivation =
         1282|     value: value.type or null == "derivation";
             |     ^
         1283|

       … from call site
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/pkgs/top-level/aliases.nix:53:12:
           52|         removeDistribute
           53|           (removeRecurseForDerivations
             |            ^
           54|             (checkInPkgs n alias)))

       … while calling 'removeRecurseForDerivations'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/pkgs/top-level/aliases.nix:25:33:
           24|   # to appear while listing all the packages available.
           25|   removeRecurseForDerivations = alias:
             |                                 ^
           26|     if alias.recurseForDerivations or false

       … while evaluating a branch condition
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/pkgs/top-level/aliases.nix:26:5:
           25|   removeRecurseForDerivations = alias:
           26|     if alias.recurseForDerivations or false
             |     ^
           27|     then lib.removeAttrs alias [ "recurseForDerivations" ]

       … from call site
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/pkgs/top-level/aliases.nix:54:14:
           53|           (removeRecurseForDerivations
           54|             (checkInPkgs n alias)))
             |              ^
           55|       aliases;

       … while calling 'checkInPkgs'
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/pkgs/top-level/aliases.nix:44:20:
           43|   # Make sure that we are not shadowing something from all-packages.nix.
           44|   checkInPkgs = n: alias:
             |                    ^
           45|     if builtins.hasAttr n super

       … while calling the 'throw' builtin
         at /nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source/pkgs/top-level/aliases.nix:160:25:
          159|   bs-platform = throw "'bs-platform' was removed as it was broken, development ended and 'melange' has superseded it"; # Added 2024-07-29
          160|   buf-language-server = throw "'buf-language-server' was removed as its development has moved to the 'buf' package"; # Added 2024-11-15
             |                         ^
          161|

       error: 'buf-language-server' was removed as its development has moved to the 'buf' package    
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358914
