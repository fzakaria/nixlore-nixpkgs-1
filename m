From: "johnhamelink" <johnhamelink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python313Package.python-ipmi: future-1.0.0 not supported for interpreter python3.13
Date: Sun, 15 Jun 2025 23:56:56 +0000
Message-ID: <417098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417098
X-GitHub-Login: johnhamelink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When trying to use this package with Python 3.13, Nix fails to build citing: "future-1.0.0 not supported for interpreter python3.13". I was able to fix this for my personal use-case by overriding:
```nix
    (python-ipmi.overridePythonAttrs (_: rec {
      propagatedBuildInputs = [];
    }))
```
But I'm not sure how best to ensure future is predicated on the Python interpreter version.

### Steps to reproduce
```
nixos-rebuild --flake . repl
Lix 2.93.0
Type :? for help.
trace: evaluation warning: You have set specialArgs.pkgs, which means that options like nixpkgs.config
and nixpkgs.overlays will be ignored. If you wish to reuse an already created
pkgs, which you know is configured correctly for this NixOS configuration,
please import the `nixosModules.readOnlyPkgs` module from the nixpkgs flake or
`(modulesPath + "/misc/nixpkgs/read-only.nix"), and set `{ nixpkgs.pkgs = <your pkgs>; }`.
This properly disables the ignored options to prevent future surprises.

trace: 

Hello and welcome to the NixOS configuration
    nixosConfigurations."saturn"
    in .

The following is loaded into nix repl's scope:

    - config   All option values
    - options  Option data and metadata
    - pkgs     Nixpkgs package set
    - lib      Nixpkgs library functions
    - other module arguments

    - flake    Flake outputs, inputs and source info of .

Use tab completion to browse around config.

Use :r to reload everything after making a change in the flake.
  (assuming . is a mutable flake ref)

See :? for more repl commands.

warning: nixos-rebuild repl does not currently enforce pure evaluation.

Loading installable ''...
Added 18 variables.
nix-repl> :b pkgs.python313Packages.python-ipmi
error:
       … while evaluating the attribute 'drvPath'
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/customisation.nix:418:7:
          417|     // {
          418|       drvPath =
             |       ^
          419|         assert condition;

       … while evaluating the attribute 'drvPath'
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/customisation.nix:418:7:
          417|     // {
          418|       drvPath =
             |       ^
          419|         assert condition;

       … while evaluating an expression to select 'drvPath' on it
         at «internal»:1:552:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: future-1.0.0 not supported for interpreter python3.13
```
### Expected behaviour

The `future` package should be predicated on the interpreter version.

### Screenshots

_No response_

### Relevant log output

Log Output
```console
error:
       … while calling anonymous lambda
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/attrsets.nix:1529:14:
         1528|         zipAttrsWith (
         1529|           n: values:
             |              ^
         1530|           let

       … while calling the 'head' builtin
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/attrsets.nix:1534:13:
         1533|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1534|             head values
             |             ^
         1535|           else

       … while calling anonymous lambda
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/attrsets.nix:1182:17:
         1181|         mapAttrs (
         1182|           name: value:
             |                 ^
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/attrsets.nix:1183:85:
         1182|           name: value:
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1184|         );

       … while calling anonymous lambda
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:273:71:
          272|           # For definitions that have an associated option
          273|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          274|

       … while evaluating the attribute 'value'
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:1084:7:
         1083|     // {
         1084|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1085|       inherit (res.defsFinal') highestPrio;

       … while calling the 'addErrorContext' builtin
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:1084:15:
         1083|     // {
         1084|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |               ^
         1085|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:1131:5:
         1130|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1131|     mergedValue =
             |     ^
         1132|       if isDefined then

       … while evaluating isDefined
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:1132:10:
         1131|     mergedValue =
         1132|       if isDefined then
             |          ^
         1133|         if all (def: type.check def.value) defsFinal then

       … while evaluating defsFinal
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:1146:17:
         1145|
         1146|     isDefined = defsFinal != [ ];
             |                 ^
         1147|

       … while evaluating the attribute 'values'
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:1125:9:
         1124|       {
         1125|         values = defs''';
             |         ^
         1126|         inherit (defs'') highestPrio;

       … while calling the 'any' builtin
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:1119:14:
         1118|           # Avoid sorting if we don't have to.
         1119|           if any (def: def.value._type or "" == "order") defs''.values then
             |              ^
         1120|             sortProperties defs''.values

       … while evaluating the attribute 'values'
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:1252:7:
         1251|     {
         1252|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |       ^
         1253|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:1252:16:
         1251|     {
         1252|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |                ^
         1253|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:1099:17:
         1098|         # Process mkMerge and mkIf properties.
         1099|         defs' = concatMap (
             |                 ^
         1100|           m:

       … while calling anonymous lambda
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:1100:11:
         1099|         defs' = concatMap (
         1100|           m:
             |           ^
         1101|           map (

       … while calling the 'map' builtin
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:1101:11:
         1100|           m:
         1101|           map (
             |           ^
         1102|             value:

       … while calling the 'addErrorContext' builtin
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:1110:14:
         1109|               }
         1110|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |              ^
         1111|         ) defs;

       … while evaluating definitions from `/nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/nixos/modules/system/activation/top-level.nix':

       … from call site
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:1110:80:
         1109|               }
         1110|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1111|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:1203:5:
         1202|   dischargeProperties =
         1203|     def:
             |     ^
         1204|     if def._type or "" == "merge" then

       … while evaluating an expression to select '_type' on it
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:1204:8:
         1203|     def:
         1204|     if def._type or "" == "merge" then
             |        ^
         1205|       concatMap dischargeProperties def.contents

       … while evaluating def
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:1204:8:
         1203|     def:
         1204|     if def._type or "" == "merge" then
             |        ^
         1205|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:770:21:
          769|             inherit (module) file;
          770|             inherit value;
             |                     ^
          771|           }) module.config

       … while evaluating system
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/nixos/modules/system/activation/top-level.nix:403:79:
          402|     system.build.toplevel =
          403|       if config.system.includeBuildDependencies then systemWithBuildDeps else system;
             |                                                                               ^
          404|

       … while evaluating baseSystemAssertWarn
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/nixos/modules/system/activation/top-level.nix:89:7:
           88|       # Avoid IFD if possible, by sidestepping replaceDependencies if no replacements are specified.
           89|       baseSystemAssertWarn
             |       ^
           90|     else

       … from call site
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/nixos/modules/system/activation/top-level.nix:80:26:
           79|   # Handle assertions and warnings
           80|   baseSystemAssertWarn = lib.asserts.checkAssertWarn config.assertions config.warnings baseSystem;
             |                          ^
           81|

       … while calling 'checkAssertWarn'
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/asserts.nix:193:27:
          192|   checkAssertWarn =
          193|     assertions: warnings: val:
             |                           ^
          194|     let

       … from call site
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/asserts.nix:200:7:
          199|     else
          200|       showWarnings warnings val;
             |       ^
          201|

       … while calling 'showWarnings'
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/trivial.nix:962:28:
          961|
          962|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                            ^
          963|

       … from call site
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/trivial.nix:962:33:
          961|
          962|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                                 ^
          963|

       … while calling 'foldr'
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/lists.nix:139:14:
          138|   foldr =
          139|     op: nul: list:
             |              ^
          140|     let

       … from call site
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/lists.nix:144:5:
          143|     in
          144|     fold' 0;
             |     ^
          145|

       … while calling 'fold''
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/lists.nix:142:15:
          141|       len = length list;
          142|       fold' = n: if n == len then nul else op (elemAt list n) (fold' (n + 1));
             |               ^
          143|     in

       … while evaluating len
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/lists.nix:142:26:
          141|       len = length list;
          142|       fold' = n: if n == len then nul else op (elemAt list n) (fold' (n + 1));
             |                          ^
          143|     in

       … while calling the 'length' builtin
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/lists.nix:141:13:
          140|     let
          141|       len = length list;
             |             ^
          142|       fold' = n: if n == len then nul else op (elemAt list n) (fold' (n + 1));

       … from call site
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/nixos/modules/system/activation/top-level.nix:80:79:
           79|   # Handle assertions and warnings
           80|   baseSystemAssertWarn = lib.asserts.checkAssertWarn config.assertions config.warnings baseSystem;
             |                                                                               ^
           81|

       … while calling anonymous lambda
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/attrsets.nix:1182:17:
         1181|         mapAttrs (
         1182|           name: value:
             |                 ^
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/attrsets.nix:1183:85:
         1182|           name: value:
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1184|         );

       … while calling anonymous lambda
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:273:71:
          272|           # For definitions that have an associated option
          273|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          274|

       … while evaluating the attribute 'value'
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:1084:7:
         1083|     // {
         1084|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1085|       inherit (res.defsFinal') highestPrio;

       … while calling the 'addErrorContext' builtin
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:1084:15:
         1083|     // {
         1084|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |               ^
         1085|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `warnings':

       (11 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/nixos/modules/system/boot/systemd.nix':

       … from call site
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:1110:80:
         1109|               }
         1110|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1111|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:1203:5:
         1202|   dischargeProperties =
         1203|     def:
             |     ^
         1204|     if def._type or "" == "merge" then

       … while evaluating an expression to select '_type' on it
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:1204:8:
         1203|     def:
         1204|     if def._type or "" == "merge" then
             |        ^
         1205|       concatMap dischargeProperties def.contents

       … while evaluating def
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:1204:8:
         1203|     def:
         1204|     if def._type or "" == "merge" then
             |        ^
         1205|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:770:21:
          769|             inherit (module) file;
          770|             inherit value;
             |                     ^
          771|           }) module.config

       … while calling the 'concatLists' builtin
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/nixos/modules/system/boot/systemd.nix:533:7:
          532|       in
          533|       concatLists (
             |       ^
          534|         mapAttrsToList (

       … while calling anonymous lambda
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/nixos/modules/system/boot/systemd.nix:535:17:
          534|         mapAttrsToList (
          535|           name: service:
             |                 ^
          536|           let

       … while calling the 'concatLists' builtin
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/nixos/modules/system/boot/systemd.nix:541:11:
          540|           in
          541|           concatLists [
             |           ^
          542|             (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))

       … from call site
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/nixos/modules/system/boot/systemd.nix:542:14:
          541|           concatLists [
          542|             (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))
             |              ^
          543|               "Service '${name}.service' with 'Type=oneshot' cannot have 'Restart=always' or 'Restart=on-success'"

       … while calling 'optional'
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/lists.nix:777:20:
          776|   */
          777|   optional = cond: elem: if cond then [ elem ] else [ ];
             |                    ^
          778|

       … while evaluating cond
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/lists.nix:777:29:
          776|   */
          777|   optional = cond: elem: if cond then [ elem ] else [ ];
             |                             ^
          778|

       … while evaluating type
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/nixos/modules/system/boot/systemd.nix:542:24:
          541|           concatLists [
          542|             (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))
             |                        ^
          543|               "Service '${name}.service' with 'Type=oneshot' cannot have 'Restart=always' or 'Restart=on-success'"

       … while evaluating an expression to select 'Type' on it
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/nixos/modules/system/boot/systemd.nix:537:42:
          536|           let
          537|             type = service.serviceConfig.Type or "";
             |                                          ^
          538|             restart = service.serviceConfig.Restart or "no";

       … from call site
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/nixos/modules/system/boot/systemd.nix:537:20:
          536|           let
          537|             type = service.serviceConfig.Type or "";
             |                    ^
          538|             restart = service.serviceConfig.Restart or "no";

       … while calling anonymous lambda
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/attrsets.nix:1182:17:
         1181|         mapAttrs (
         1182|           name: value:
             |                 ^
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/attrsets.nix:1183:85:
         1182|           name: value:
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1184|         );

       … while calling anonymous lambda
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:273:71:
          272|           # For definitions that have an associated option
          273|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          274|

       … while evaluating the attribute 'value'
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:1084:7:
         1083|     // {
         1084|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1085|       inherit (res.defsFinal') highestPrio;

       … while calling the 'addErrorContext' builtin
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:1084:15:
         1083|     // {
         1084|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |               ^
         1085|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `systemd.services.home-assistant.serviceConfig':

       (14 duplicate frames omitted)

       … while calling the 'isBool' builtin
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:1207:10:
         1206|     else if def._type or "" == "if" then
         1207|       if isBool def.condition then
             |          ^
         1208|         if def.condition then dischargeProperties def.content else [ ]

       … while evaluating the attribute 'condition'
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:1363:13:
         1362|     _type = "if";
         1363|     inherit condition content;
             |             ^
         1364|   };

       … while evaluating the attribute 'condition'
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:1363:13:
         1362|     _type = "if";
         1363|     inherit condition content;
             |             ^
         1364|   };

       … from call site
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/nixos/lib/systemd-unit-options.nix:485:23:
          484|       config = mkMerge [
          485|         (mkIf (config.preStart != "") rec {
             |                       ^
          486|           jobScripts = makeJobScript {

       … while calling anonymous lambda
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/attrsets.nix:1182:17:
         1181|         mapAttrs (
         1182|           name: value:
             |                 ^
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/attrsets.nix:1183:85:
         1182|           name: value:
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1184|         );

       … while calling anonymous lambda
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:273:71:
          272|           # For definitions that have an associated option
          273|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          274|

       … while evaluating the attribute 'value'
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:1084:7:
         1083|     // {
         1084|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1085|       inherit (res.defsFinal') highestPrio;

       … while calling the 'addErrorContext' builtin
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:1084:15:
         1083|     // {
         1084|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |               ^
         1085|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `systemd.services.home-assistant.preStart':

       (11 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/nixos/modules/services/home-automation/home-assistant.nix':

       … from call site
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:1110:80:
         1109|               }
         1110|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1111|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:1203:5:
         1202|   dischargeProperties =
         1203|     def:
             |     ^
         1204|     if def._type or "" == "merge" then

       … while evaluating an expression to select '_type' on it
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:1204:8:
         1203|     def:
         1204|     if def._type or "" == "merge" then
             |        ^
         1205|       concatMap dischargeProperties def.contents

       … while evaluating def
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:1204:8:
         1203|     def:
         1204|     if def._type or "" == "merge" then
             |        ^
         1205|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/modules.nix:770:21:
          769|             inherit (module) file;
          770|             inherit value;
             |                     ^
          771|           }) module.config

       … while evaluating copyCustomComponents
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/nixos/modules/services/home-automation/home-assistant.nix:710:11:
          709|         + copyCustomLovelaceModules
          710|         + copyCustomComponents
             |           ^
          711|         + removeBlueprints

       … from call site
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/nixos/modules/services/home-automation/home-assistant.nix:676:38:
          675|             # recreate symlinks for desired components
          676|             declare -a components=(${escapeShellArgs cfg.customComponents})
             |                                      ^
          677|             for component in "''${components[@]}"; do

       … while calling 'concatMapStringsSep'
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/strings.nix:231:13:
          230|   concatMapStringsSep =
          231|     sep: f: list:
             |             ^
          232|     concatStringsSep sep (map f list);

       … while calling the 'concatStringsSep' builtin
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/strings.nix:232:5:
          231|     sep: f: list:
          232|     concatStringsSep sep (map f list);
             |     ^
          233|

       … while calling 'escapeShellArg'
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/strings.nix:1171:5:
         1170|   escapeShellArg =
         1171|     arg:
             |     ^
         1172|     let

       … while calling the 'match' builtin
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/strings.nix:1175:8:
         1174|     in
         1175|     if match "[[:alnum:],._+:@%/-]+" string == null then
             |        ^
         1176|       "'${replaceString "'" "'\\''" string}'"

       … while evaluating the second argument passed to builtins.match

       … while calling the 'toString' builtin
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/strings.nix:1173:16:
         1172|     let
         1173|       string = toString arg;
             |                ^
         1174|     in

       … while evaluating the attribute 'outPath'
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/customisation.nix:421:7:
          420|         drv.drvPath;
          421|       outPath =
             |       ^
          422|         assert condition;

       … while calling the 'getAttr' builtin
         at «internal»:1:500:
       … while calling the 'derivationStrict' builtin
         at «internal»:1:208:
       … while evaluating derivation 'python3.13-ateodorescu-ipmi-1.7.0'
         whose name attribute is located at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/pkgs/stdenv/generic/make-derivation.nix:461:13

       … while evaluating attribute 'propagatedBuildInputs' of derivation 'python3.13-ateodorescu-ipmi-1.7.0'
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/pkgs/stdenv/generic/make-derivation.nix:523:13:
          522|             depsHostHostPropagated = elemAt (elemAt propagatedDependencies 1) 0;
          523|             propagatedBuildInputs = elemAt (elemAt propagatedDependencies 1) 1;
             |             ^
          524|             depsTargetTargetPropagated = elemAt (elemAt propagatedDependencies 2) 0;

       … while evaluating the attribute 'out.outPath'
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/customisation.nix:400:13:
          399|               drv.${outputName}.drvPath;
          400|             outPath =
             |             ^
          401|               assert condition;

       … while evaluating the attribute 'out.outPath'
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/customisation.nix:400:13:
          399|               drv.${outputName}.drvPath;
          400|             outPath =
             |             ^
          401|               assert condition;

       … while calling the 'getAttr' builtin
         at «internal»:1:500:
       … while calling the 'derivationStrict' builtin
         at «internal»:1:208:
       … while evaluating derivation 'python3.13-python-ipmi-0.5.7'
         whose name attribute is located at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/pkgs/stdenv/generic/make-derivation.nix:461:13

       … while evaluating attribute 'propagatedBuildInputs' of derivation 'python3.13-python-ipmi-0.5.7'
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/pkgs/stdenv/generic/make-derivation.nix:523:13:
          522|             depsHostHostPropagated = elemAt (elemAt propagatedDependencies 1) 0;
          523|             propagatedBuildInputs = elemAt (elemAt propagatedDependencies 1) 1;
             |             ^
          524|             depsTargetTargetPropagated = elemAt (elemAt propagatedDependencies 2) 0;

       … while evaluating condition
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/lib/customisation.nix:401:22:
          400|             outPath =
          401|               assert condition;
             |                      ^
          402|               drv.${outputName}.outPath;

       … caused by explicit throw
         at /nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source/pkgs/development/interpreters/python/mk-python-derivation.nix:483:14:
          482|           drv.disabled
          483|           -> throw "${removePrefix namePrefix drv.name} not supported for interpreter ${python.executable}"
             |              ^
          484|         ) { } drv

       error: future-1.0.0 not supported for interpreter python3.13
Command '['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', 'git+file:///home/john/.config/nix#nixosConfigurations."sun".config.system.build.toplevel', '--show-trace', '--no-link']' returned non-zero exit status 1.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.9-zen1, NixOS, 25.11 (Xantusia), 25.11.20250607.3e3afe5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/john/.config/nix/nix.conf:/nix/store/zf2rldf78jiyjqhcj103zj9918vvi3hp-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/guix/current/etc/xdg/nix/nix.conf:/home/john/.guix-home/profile/etc/xdg/nix/nix.conf:/home/john/.guix-profile/etc/xdg/nix/nix.conf:/home/john/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/john/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/john/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/1gy9ax810zrn719m3r71564ckq39yc31-lix-2.93.0/share`
 - nixpkgs: `/nix/store/syvnmj3hhckkbncm94kfkbl76qsdqqj3-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/417098
