From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nstallation-cd-graphical-calamares: plymouth errors
Date: Sat, 31 May 2025 14:02:44 +0000
Message-ID: <412565.c2925224846@nixpkgs.nixlore.dev>
In-Reply-To: <412565@nixpkgs.nixlore.dev>
References: <412565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412565#issuecomment-2925224846
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the logs with `--show-trace`
```
❯ nix build .\#nixosConfigurations.installer.config.system.build.isoImage --show-trace
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nixos-plasma6-25.11.20250523.223d529-x86_64-linux.iso'
         whose name attribute is located at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'sources' of derivation 'nixos-plasma6-25.11.20250523.223d529-x86_64-linux.iso'
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/nixos/lib/make-iso9660-image.nix:99:3:
           98|
           99|   sources = map (x: x.source) contents;
             |   ^
          100|   targets = map (x: x.target) contents;

       … while calling the 'map' builtin
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/nixos/lib/make-iso9660-image.nix:99:13:
           98|
           99|   sources = map (x: x.source) contents;
             |             ^
          100|   targets = map (x: x.target) contents;

       … from call site
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/nixos/modules/installer/cd-dvd/iso-image.nix:991:58:
          990|       {
          991|         inherit (config.isoImage) compressImage volumeID contents;
             |                                                          ^
          992|         isoName = "${config.image.baseName}.iso";

       … while calling anonymous lambda
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/attrsets.nix:1182:17:
         1181|         mapAttrs (
         1182|           name: value:
             |                 ^
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/attrsets.nix:1183:85:
         1182|           name: value:
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1184|         );

       … while calling anonymous lambda
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/modules.nix:273:71:
          272|           # For definitions that have an associated option
          273|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          274|

       … while evaluating the attribute 'value'
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/modules.nix:1084:7:
         1083|     // {
         1084|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1085|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `isoImage.contents':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/modules.nix:1131:5:
         1130|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1131|     mergedValue =
             |     ^
         1132|       if isDefined then

       … while evaluating a branch condition
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/modules.nix:1132:7:
         1131|     mergedValue =
         1132|       if isDefined then
             |       ^
         1133|         if all (def: type.check def.value) defsFinal then

       … while evaluating the attribute 'values'
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/modules.nix:1125:9:
         1124|       {
         1125|         values = defs''';
             |         ^
         1126|         inherit (defs'') highestPrio;

       … while evaluating a branch condition
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/modules.nix:1119:11:
         1118|           # Avoid sorting if we don't have to.
         1119|           if any (def: def.value._type or "" == "order") defs''.values then
             |           ^
         1120|             sortProperties defs''.values

       … while calling the 'any' builtin
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/modules.nix:1119:14:
         1118|           # Avoid sorting if we don't have to.
         1119|           if any (def: def.value._type or "" == "order") defs''.values then
             |              ^
         1120|             sortProperties defs''.values

       … while evaluating the attribute 'values'
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/modules.nix:1252:7:
         1251|     {
         1252|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |       ^
         1253|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/modules.nix:1252:16:
         1251|     {
         1252|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |                ^
         1253|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/modules.nix:1099:17:
         1098|         # Process mkMerge and mkIf properties.
         1099|         defs' = concatMap (
             |                 ^
         1100|           m:

       … while calling anonymous lambda
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/modules.nix:1100:11:
         1099|         defs' = concatMap (
         1100|           m:
             |           ^
         1101|           map (

       … while calling the 'map' builtin
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/modules.nix:1101:11:
         1100|           m:
         1101|           map (
             |           ^
         1102|             value:

       … while evaluating definitions from `/nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/nixos/modules/installer/cd-dvd/iso-image.nix':

       … from call site
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/modules.nix:1110:80:
         1109|               }
         1110|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1111|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/modules.nix:1203:5:
         1202|   dischargeProperties =
         1203|     def:
             |     ^
         1204|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/modules.nix:1204:5:
         1203|     def:
         1204|     if def._type or "" == "merge" then
             |     ^
         1205|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/modules.nix:770:21:
          769|             inherit (module) file;
          770|             inherit value;
             |                     ^
          771|           }) module.config

       … while calling the 'foldl'' builtin
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/nixos/modules/installer/cd-dvd/iso-image.nix:934:10:
          933|       ]
          934|       ++ lib.unique (cfgFiles config)
             |          ^
          935|       ++ lib.optionals (config.isoImage.makeBiosBootable) [

       … while calling anonymous lambda
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/lists.nix:1865:25:
         1864|   */
         1865|   unique = foldl' (acc: e: if elem e acc then acc else acc ++ [ e ]) [ ];
             |                         ^
         1866|

       … while evaluating a branch condition
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/lists.nix:1865:28:
         1864|   */
         1865|   unique = foldl' (acc: e: if elem e acc then acc else acc ++ [ e ]) [ ];
             |                            ^
         1866|

       … while calling the 'elem' builtin
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/lists.nix:1865:31:
         1864|   */
         1865|   unique = foldl' (acc: e: if elem e acc then acc else acc ++ [ e ]) [ ];
             |                               ^
         1866|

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

       … while evaluating derivation 'initrd-linux-6.14.8'
         whose name attribute is located at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'closureInfo' of derivation 'initrd-linux-6.14.8'
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/pkgs/build-support/kernel/make-initrd.nix:122:5:
          121|
          122|     closureInfo = "${pkgsBuildHost.closureInfo { rootPaths = objects; }}";
             |     ^
          123|   }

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

       … while evaluating derivation 'closure-info'
         whose name attribute is located at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'exportReferencesGraph' of derivation 'closure-info'
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/pkgs/build-support/closure-info.nix:49:3:
           48|
           49|   exportReferencesGraph.closure = rootPaths;
             |   ^
           50|

       … while evaluating attribute 'closure'
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/pkgs/build-support/closure-info.nix:49:3:
           48|
           49|   exportReferencesGraph.closure = rootPaths;
             |   ^
           50|

       … while evaluating list element at index 0
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/pkgs/build-support/closure-info.nix:49:3:
           48|
           49|   exportReferencesGraph.closure = rootPaths;
             |   ^
           50|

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

       … while evaluating derivation 'stage-1-init.sh'
         whose name attribute is located at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'buildPhase' of derivation 'stage-1-init.sh'
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/pkgs/build-support/replace-vars/replace-vars-with.nix:85:5:
           84|
           85|     buildPhase = ''
             |     ^
           86|       runHook preBuild

       … while calling the 'concatStringsSep' builtin
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/pkgs/build-support/replace-vars/replace-vars-with.nix:94:37:
           93|
           94|       substitute "$src" "$target" ${lib.concatStringsSep " " substitutions}
             |                                     ^
           95|

       … from call site
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/pkgs/build-support/replace-vars/replace-vars-with.nix:64:6:
           63|     (lib.escapeShellArg "@${name}@")
           64|     (lib.escapeShellArg (lib.defaultTo "@${name}@" value))
             |      ^
           65|   ];

       … while calling 'escapeShellArg'
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/strings.nix:1136:5:
         1135|   escapeShellArg =
         1136|     arg:
             |     ^
         1137|     let

       … while evaluating a branch condition
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/strings.nix:1140:5:
         1139|     in
         1140|     if match "[[:alnum:],._+:@%/-]+" string == null then
             |     ^
         1141|       "'${replaceStrings [ "'" ] [ "'\\''" ] string}'"

       … while calling the 'match' builtin
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/strings.nix:1140:8:
         1139|     in
         1140|     if match "[[:alnum:],._+:@%/-]+" string == null then
             |        ^
         1141|       "'${replaceStrings [ "'" ] [ "'\\''" ] string}'"

       … while evaluating the second argument passed to builtins.match

       … while calling the 'toString' builtin
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/strings.nix:1138:16:
         1137|     let
         1138|       string = toString arg;
             |                ^
         1139|     in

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

       … while evaluating derivation 'extra-utils'
         whose name attribute is located at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'buildCommand' of derivation 'extra-utils'
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … from call site
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/nixos/modules/system/boot/stage-1.nix:187:11:
          186|
          187|         ${config.boot.initrd.extraUtilsCommands}
             |           ^
          188|

       … while calling anonymous lambda
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/attrsets.nix:1182:17:
         1181|         mapAttrs (
         1182|           name: value:
             |                 ^
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/attrsets.nix:1183:85:
         1182|           name: value:
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1184|         );

       … while calling anonymous lambda
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/modules.nix:273:71:
          272|           # For definitions that have an associated option
          273|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          274|

       … while evaluating the attribute 'value'
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/modules.nix:1084:7:
         1083|     // {
         1084|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1085|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `boot.initrd.extraUtilsCommands':

       (10 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/nixos/modules/system/boot/plymouth.nix':

       … from call site
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/modules.nix:1110:80:
         1109|               }
         1110|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1111|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/modules.nix:1203:5:
         1202|   dischargeProperties =
         1203|     def:
             |     ^
         1204|     if def._type or "" == "merge" then

       … from call site
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/modules.nix:1208:31:
         1207|       if isBool def.condition then
         1208|         if def.condition then dischargeProperties def.content else [ ]
             |                               ^
         1209|       else

       … while calling 'dischargeProperties'
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/modules.nix:1203:5:
         1202|   dischargeProperties =
         1203|     def:
             |     ^
         1204|     if def._type or "" == "merge" then

       … from call site
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/modules.nix:1208:31:
         1207|       if isBool def.condition then
         1208|         if def.condition then dischargeProperties def.content else [ ]
             |                               ^
         1209|       else

       … while calling 'dischargeProperties'
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/modules.nix:1203:5:
         1202|   dischargeProperties =
         1203|     def:
             |     ^
         1204|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/modules.nix:1204:5:
         1203|     def:
         1204|     if def._type or "" == "merge" then
             |     ^
         1205|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'content'
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/modules.nix:1363:23:
         1362|     _type = "if";
         1363|     inherit condition content;
             |                       ^
         1364|   };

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

       … while evaluating derivation 'plymouth-themes'
         whose name attribute is located at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'passAsFile' of derivation 'plymouth-themes'
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/pkgs/build-support/trivial-builders/default.nix:81:9:
           80|         inherit buildCommand name;
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);
             |         ^
           82|       }

       … while evaluating the attribute 'passAsFile'
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/pkgs/build-support/buildenv/default.nix:113:9:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |         ^
          114|       }

       … while evaluating a branch condition
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/pkgs/build-support/buildenv/default.nix:113:22:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                      ^
          114|       }

       … in the argument of the not operator
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/pkgs/build-support/buildenv/default.nix:113:52:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                                                    ^
          114|       }

       … while calling the 'lessThan' builtin
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/pkgs/build-support/buildenv/default.nix:113:52:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                                                    ^
          114|       }

       … while calling the 'stringLength' builtin
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/pkgs/build-support/buildenv/default.nix:113:25:
          112|         # XXX: The size is somewhat arbitrary
          113|         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                         ^
          114|       }

       … while calling the 'toJSON' builtin
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/pkgs/build-support/buildenv/default.nix:108:16:
          107|           ;
          108|         pkgs = builtins.toJSON chosenOutputs;
             |                ^
          109|         extraPathsFrom = lib.optional includeClosures (writeClosure pathsForClosure);

       … while evaluating list element at index 2

       … while evaluating attribute 'paths'
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/pkgs/build-support/buildenv/default.nix:68:7:
           67|     chosenOutputs = map (drv: {
           68|       paths =
             |       ^
           69|         # First add the usual output(s): respect if user has chosen explicitly,

       … while evaluating list element at index 0
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/pkgs/build-support/buildenv/default.nix:68:7:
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

       … while evaluating derivation 'stylix-plymouth'
         whose name attribute is located at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'buildCommand' of derivation 'stylix-plymouth'
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … from call site
         at /nix/store/ciypv7q05d9q01b9gvj6ajy973gnpksp-source/modules/plymouth/nixos.nix:11:17:
           10|
           11|   themeScript = import ./theme-script.nix args;
             |                 ^
           12|

       … while calling anonymous lambda
         at /nix/store/ciypv7q05d9q01b9gvj6ajy973gnpksp-source/modules/plymouth/theme-script.nix:1:1:
            1| {
             | ^
            2|   lib,

       … while calling the 'toFile' builtin
         at /nix/store/ciypv7q05d9q01b9gvj6ajy973gnpksp-source/modules/plymouth/theme-script.nix:17:1:
           16| in
           17| builtins.toFile "stylix-plymouth-theme" ''
             | ^
           18|   center_x = Window.GetWidth() / 2;

       … while evaluating the second argument passed to builtins.toFile

       … while evaluating the attribute 'lib.stylix.colors'
         at /nix/store/ciypv7q05d9q01b9gvj6ajy973gnpksp-source/stylix/palette.nix:167:5:
          166|     # https://github.com/SenchoPens/base16.nix/blob/b390e87cd404e65ab4d786666351f1292e89162a/README.md#theme-step-22
          167|     lib.stylix.colors = (cfg.base16.mkSchemeAttrs cfg.base16Scheme).override cfg.override;
             |     ^
          168|

       … from call site
         at /nix/store/ciypv7q05d9q01b9gvj6ajy973gnpksp-source/stylix/palette.nix:167:26:
          166|     # https://github.com/SenchoPens/base16.nix/blob/b390e87cd404e65ab4d786666351f1292e89162a/README.md#theme-step-22
          167|     lib.stylix.colors = (cfg.base16.mkSchemeAttrs cfg.base16Scheme).override cfg.override;
             |                          ^
          168|

       … while calling 'mkSchemeAttrs'
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/mk-scheme-attrs.nix:110:5:
          109|     # (see https://github.com/base16-project/home/blob/main/builder.md#schemes-repository).
          110|     scheme:
             |     ^
          111|     let

       … in the left operand of the update (//) operator
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/mk-scheme-attrs.nix:121:24:
          120|       populatedColors = colors inputAttrs;
          121|     in populatedColors // allMeta // {
             |                        ^
          122|       withHashtag = populatedColors.withHashtag // allMeta;

       … from call site
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/mk-scheme-attrs.nix:120:25:
          119|       allMeta = inputMeta // builderMeta // coercionMeta // checkMeta // overrideMeta;
          120|       populatedColors = colors inputAttrs;
             |                         ^
          121|     in populatedColors // allMeta // {

       … while calling 'colors'
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/colors.nix:62:12:
           61|   */
           62|   colors = scheme:
             |            ^
           63|     let

       … in the left operand of the update (//) operator
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/colors.nix:123:14:
          122|
          123|     in based // { inherit toList withHashtag; };
             |              ^
          124|

       … in the left operand of the update (//) operator
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/colors.nix:113:24:
          112|
          113|       based = base-hex // base-hex-rgb // base-rgb-rgb
             |                        ^
          114|         // base-dec-rgb // base-hex-bgr // base-short

       … from call site
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/colors.nix:89:18:
           88|
           89|       base-hex = lib.mapAttrs' (k: v: lib.nameValuePair "${k}-hex" v) base;
             |                  ^
           90|       base-short = lib.mapAttrs' (k: v: lib.nameValuePair "${k}" v) base;

       … while calling 'mapAttrs''
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/attrsets.nix:1045:18:
         1044|   */
         1045|   mapAttrs' = f: set: listToAttrs (mapAttrsToList f set);
             |                  ^
         1046|

       … while calling the 'listToAttrs' builtin
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/attrsets.nix:1045:23:
         1044|   */
         1045|   mapAttrs' = f: set: listToAttrs (mapAttrsToList f set);
             |                       ^
         1046|

       … from call site
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/attrsets.nix:1045:36:
         1044|   */
         1045|   mapAttrs' = f: set: listToAttrs (mapAttrsToList f set);
             |                                    ^
         1046|

       … while calling 'mapAttrsToList'
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/attrsets.nix:1079:23:
         1078|   */
         1079|   mapAttrsToList = f: attrs: attrValues (mapAttrs f attrs);
             |                       ^
         1080|

       … while calling the 'attrValues' builtin
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/attrsets.nix:1079:30:
         1078|   */
         1079|   mapAttrsToList = f: attrs: attrValues (mapAttrs f attrs);
             |                              ^
         1080|

       … while calling the 'mapAttrs' builtin
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/attrsets.nix:1079:42:
         1078|   */
         1079|   mapAttrsToList = f: attrs: attrValues (mapAttrs f attrs);
             |                                          ^
         1080|

       … from call site
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/colors.nix:65:15:
           64|       # normalize-colors will already be checked or is not in danger anyhow
           65|       base = (normalize-colors "" scheme).value;
             |               ^
           66|       # define local helper functions:

       … while calling 'normalize-colors'
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/util.nix:70:31:
           69|   */
           70|   normalize-colors = err-msg: raw:
             |                               ^
           71|     let

       … while calling a functor (an attribute set with a '__functor' attribute)
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/util.nix:74:8:
           73|       check-color = color: builtins.isString color && builtins.stringLength (lib.removePrefix "#" color) == 6;
           74|     in success-monad baseXXs {
             |        ^
           75|       f = baseXXs:

       … from call site
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/util.nix:7:9:
            6|         inherit success value;
            7|         __functor = self: { f, err-msg ? "" }:
             |         ^
            8|           let

       … while calling '__functor'
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/util.nix:7:27:
            6|         inherit success value;
            7|         __functor = self: { f, err-msg ? "" }:
             |                           ^
            8|           let

       … from call site
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/util.nix:14:14:
           13|                   else trace-err { success = false; inherit (self) value; };
           14|           in res new;
             |              ^
           15|       };

       … while evaluating a branch condition
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/util.nix:12:19:
           11|             trace-err = if err-msg == "" then (x: x) else builtins.trace err-msg;
           12|             new = if evaled'.success then evaled'
             |                   ^
           13|                   else trace-err { success = false; inherit (self) value; };

       … while evaluating the attribute 'success'
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/util.nix:79:11:
           78|         in {
           79|           success = builtins.length are-colors >= 1 && builtins.all (x: x) are-colors;
             |           ^
           80|           value = builtins.mapAttrs (_: value: lib.toLower (lib.removePrefix "#" value)) baseXXs;

       … in the left operand of the AND (&&) operator
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/util.nix:79:53:
           78|         in {
           79|           success = builtins.length are-colors >= 1 && builtins.all (x: x) are-colors;
             |                                                     ^
           80|           value = builtins.mapAttrs (_: value: lib.toLower (lib.removePrefix "#" value)) baseXXs;

       … in the argument of the not operator
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/util.nix:79:48:
           78|         in {
           79|           success = builtins.length are-colors >= 1 && builtins.all (x: x) are-colors;
             |                                                ^
           80|           value = builtins.mapAttrs (_: value: lib.toLower (lib.removePrefix "#" value)) baseXXs;

       … while calling the 'lessThan' builtin
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/util.nix:79:48:
           78|         in {
           79|           success = builtins.length are-colors >= 1 && builtins.all (x: x) are-colors;
             |                                                ^
           80|           value = builtins.mapAttrs (_: value: lib.toLower (lib.removePrefix "#" value)) baseXXs;

       … while calling the 'length' builtin
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/util.nix:79:21:
           78|         in {
           79|           success = builtins.length are-colors >= 1 && builtins.all (x: x) are-colors;
             |                     ^
           80|           value = builtins.mapAttrs (_: value: lib.toLower (lib.removePrefix "#" value)) baseXXs;

       … while calling the 'attrValues' builtin
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/util.nix:77:24:
           76|         let
           77|           are-colors = builtins.attrValues (builtins.mapAttrs (_: check-color) baseXXs);
             |                        ^
           78|         in {

       … while calling the 'mapAttrs' builtin
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/util.nix:77:45:
           76|         let
           77|           are-colors = builtins.attrValues (builtins.mapAttrs (_: check-color) baseXXs);
             |                                             ^
           78|         in {

       … from call site
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/util.nix:72:17:
           71|     let
           72|       baseXXs = lib.filterAttrs (name: _: lib.hasPrefix "base" name && builtins.stringLength name == 6) raw;
             |                 ^
           73|       check-color = color: builtins.isString color && builtins.stringLength (lib.removePrefix "#" color) == 6;

       … while calling 'filterAttrs'
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/attrsets.nix:657:23:
          656|   */
          657|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                       ^
          658|

       … while calling the 'removeAttrs' builtin
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/attrsets.nix:657:28:
          656|   */
          657|   filterAttrs = pred: set: removeAttrs set (filter (name: !pred name set.${name}) (attrNames set));
             |                            ^
          658|

       … from call site
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/mk-scheme-attrs.nix:113:20:
          112|       inherit (yaml-scheme2attrs scheme) parsedInput check;
          113|       inputAttrs = mkBase24 parsedInput;
             |                    ^
          114|       inputMeta = input-meta inputAttrs;

       … while calling 'mkBase24'
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/colors.nix:25:14:
           24|   */
           25|   mkBase24 = scheme: scheme // {
             |              ^
           26|     base10 = scheme.base10 or scheme.base00;

       … in the left operand of the update (//) operator
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/colors.nix:25:29:
           24|   */
           25|   mkBase24 = scheme: scheme // {
             |                             ^
           26|     base10 = scheme.base10 or scheme.base00;

       … while evaluating the attribute 'parsedInput'
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/mk-scheme-attrs.nix:47:24:
           46|       parsedInput = if is-not-parsed then parsedInput' else { inherit (parsed) slug; } // parsedInput';
           47|     in { inherit check parsedInput; };
             |                        ^
           48|

       … in the right operand of the update (//) operator
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/mk-scheme-attrs.nix:46:88:
           45|         else pkgs.emptyDirectory;
           46|       parsedInput = if is-not-parsed then parsedInput' else { inherit (parsed) slug; } // parsedInput';
             |                                                                                        ^
           47|     in { inherit check parsedInput; };

       … while evaluating a branch condition
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/mk-scheme-attrs.nix:35:12:
           34|           checked = normalize-colors msg.scheme-check-failed unchecked;
           35|         in if checked.success then unchecked else throw ''
             |            ^
           36|           ${msg.bad-mkSchemeAttrs-input}

       … from call site
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/mk-scheme-attrs.nix:34:21:
           33|           unchecked = convert-scheme-to-common-format raw;
           34|           checked = normalize-colors msg.scheme-check-failed unchecked;
             |                     ^
           35|         in if checked.success then unchecked else throw ''

       (16 duplicate frames omitted)

       … from call site
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/mk-scheme-attrs.nix:33:23:
           32|           raw = if is-not-parsed then scheme else parsed.scheme;
           33|           unchecked = convert-scheme-to-common-format raw;
             |                       ^
           34|           checked = normalize-colors msg.scheme-check-failed unchecked;

       … while calling 'convert-scheme-to-common-format'
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/util.nix:57:37:
           56|   */
           57|   convert-scheme-to-common-format = raw:
             |                                     ^
           58|     (raw.palette or {})

       … in the left operand of the update (//) operator
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/util.nix:59:5:
           58|     (raw.palette or {})
           59|     // {
             |     ^
           60|       scheme = raw.name or "untitled";

       … while evaluating the attribute 'scheme'
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/mk-scheme-attrs.nix:14:5:
           13|     ));
           14|     scheme = yaml2attrs yaml2attrs-args;
             |     ^
           15|   };

       … from call site
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/mk-scheme-attrs.nix:14:14:
           13|     ));
           14|     scheme = yaml2attrs yaml2attrs-args;
             |              ^
           15|   };

       … while calling 'yaml2attrs'
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/util.nix:87:16:
           86|   */
           87|   yaml2attrs = {
             |                ^
           88|     # The file to parse.

       … while evaluating a branch condition
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/util.nix:104:9:
          103|       else if use-ifd == "never" then
          104|         if (check without-ifd).success then without-ifd
             |         ^
          105|         else builtins.trace msg.no-ifd-failed without-ifd

       … from call site
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/util.nix:104:13:
          103|       else if use-ifd == "never" then
          104|         if (check without-ifd).success then without-ifd
             |             ^
          105|         else builtins.trace msg.no-ifd-failed without-ifd

       … while calling anonymous lambda
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/util.nix:96:14:
           95|     # The default checks as if we are trying to parse a scheme.
           96|     check ? (raw: normalize-colors msg.scheme-check-failed (convert-scheme-to-common-format raw)),
             |              ^
           97|   }:

       … from call site
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/util.nix:96:19:
           95|     # The default checks as if we are trying to parse a scheme.
           96|     check ? (raw: normalize-colors msg.scheme-check-failed (convert-scheme-to-common-format raw)),
             |                   ^
           97|   }:

       (16 duplicate frames omitted)

       … from call site
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/util.nix:96:61:
           95|     # The default checks as if we are trying to parse a scheme.
           96|     check ? (raw: normalize-colors msg.scheme-check-failed (convert-scheme-to-common-format raw)),
             |                                                             ^
           97|   }:

       … while calling 'convert-scheme-to-common-format'
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/util.nix:57:37:
           56|   */
           57|   convert-scheme-to-common-format = raw:
             |                                     ^
           58|     (raw.palette or {})

       … in the left operand of the update (//) operator
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/util.nix:59:5:
           58|     (raw.palette or {})
           59|     // {
             |     ^
           60|       scheme = raw.name or "untitled";

       … from call site
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/util.nix:99:21:
           98|     let
           99|       without-ifd = fromYaml (builtins.readFile yaml);
             |                     ^
          100|       with-ifd = builtins.fromJSON (builtins.readFile (yaml2json yaml));

       … while calling 'parse'
         at /nix/store/kbjvsxnz3w9j29m2lmxv6psbcgn4mkdr-source/fromYaml.nix:34:11:
           33|
           34|   parse = text: let
             |           ^
           35|     lines = l.splitString "\n" text;

       … from call site
         at /nix/store/kbjvsxnz3w9j29m2lmxv6psbcgn4mkdr-source/fromYaml.nix:182:5:
          181|   in
          182|     make filtered (-1);
             |     ^
          183| in

       … while calling 'make'
         at /nix/store/kbjvsxnz3w9j29m2lmxv6psbcgn4mkdr-source/fromYaml.nix:108:19:
          107|     */
          108|     make = lines: i: let
             |                   ^
          109|       mNext = l.elemAt matched (i + 1);

       … from call site
         at /nix/store/kbjvsxnz3w9j29m2lmxv6psbcgn4mkdr-source/fromYaml.nix:143:9:
          142|       childrenMerged =
          143|         l.foldl
             |         ^
          144|         (all: cObj: (

       … while calling 'foldl'
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/lists.nix:194:14:
          193|   foldl =
          194|     op: nul: list:
             |              ^
          195|     let

       … from call site
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/lists.nix:198:5:
          197|     in
          198|     foldl' (length list - 1);
             |     ^
          199|

       … while calling 'foldl''
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/lists.nix:196:16:
          195|     let
          196|       foldl' = n: if n == -1 then nul else op (foldl' (n - 1)) (elemAt list n);
             |                ^
          197|     in

       … while evaluating a branch condition
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/lists.nix:196:19:
          195|     let
          196|       foldl' = n: if n == -1 then nul else op (foldl' (n - 1)) (elemAt list n);
             |                   ^
          197|     in

       … while calling the 'sub' builtin
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/lists.nix:198:25:
          197|     in
          198|     foldl' (length list - 1);
             |                         ^
          199|

       … while calling the 'length' builtin
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/lists.nix:198:13:
          197|     in
          198|     foldl' (length list - 1);
             |             ^
          199|

       … while calling the 'map' builtin
         at /nix/store/kbjvsxnz3w9j29m2lmxv6psbcgn4mkdr-source/fromYaml.nix:138:9:
          137|       childObjects =
          138|         l.map
             |         ^
          139|         (sIdx: make lines sIdx)

       … while evaluating a branch condition
         at /nix/store/kbjvsxnz3w9j29m2lmxv6psbcgn4mkdr-source/fromYaml.nix:135:9:
          134|       childIdxs =
          135|         if childIndent == null then [] else findChildIdxs (i+1);
             |         ^
          136|

       … while evaluating a branch condition
         at /nix/store/kbjvsxnz3w9j29m2lmxv6psbcgn4mkdr-source/fromYaml.nix:130:9:
          129|       childIndent =
          130|         if mNext.indent > currIndent
             |         ^
          131|         then mNext.indent

       … while calling the 'lessThan' builtin
         at /nix/store/kbjvsxnz3w9j29m2lmxv6psbcgn4mkdr-source/fromYaml.nix:130:25:
          129|       childIndent =
          130|         if mNext.indent > currIndent
             |                         ^
          131|         then mNext.indent

       … while calling the 'elemAt' builtin
         at /nix/store/kbjvsxnz3w9j29m2lmxv6psbcgn4mkdr-source/fromYaml.nix:109:15:
          108|     make = lines: i: let
          109|       mNext = l.elemAt matched (i + 1);
             |               ^
          110|       m = l.elemAt matched i;

       … while calling the 'map' builtin
         at /nix/store/kbjvsxnz3w9j29m2lmxv6psbcgn4mkdr-source/fromYaml.nix:49:15:
           48|     # extract indent, key, value, isListEntry for each line
           49|     matched = l.map (line: matchLine line) filtered;
             |               ^
           50|

       … while calling the 'filter' builtin
         at /nix/store/kbjvsxnz3w9j29m2lmxv6psbcgn4mkdr-source/fromYaml.nix:41:7:
           40|     filtered =
           41|       l.filter
             |       ^
           42|       (line:

       … from call site
         at /nix/store/kbjvsxnz3w9j29m2lmxv6psbcgn4mkdr-source/fromYaml.nix:35:13:
           34|   parse = text: let
           35|     lines = l.splitString "\n" text;
             |             ^
           36|

       … while calling 'splitString'
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/strings.nix:1644:10:
         1643|   splitString =
         1644|     sep: s:
             |          ^
         1645|     let

       … while calling the 'map' builtin
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/strings.nix:1650:5:
         1649|     in
         1650|     map (addContextFrom s) splits;
             |     ^
         1651|

       … while calling the 'filter' builtin
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/strings.nix:1646:16:
         1645|     let
         1646|       splits = builtins.filter builtins.isString (
             |                ^
         1647|         builtins.split (escapeRegex (toString sep)) (toString s)

       … while calling the 'split' builtin
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/strings.nix:1647:9:
         1646|       splits = builtins.filter builtins.isString (
         1647|         builtins.split (escapeRegex (toString sep)) (toString s)
             |         ^
         1648|       );

       … while evaluating the second argument passed to builtins.split

       … while calling the 'toString' builtin
         at /nix/store/cfdid6hqa8anvigplqvmj5nqj5cbqc2j-source/lib/strings.nix:1647:54:
         1646|       splits = builtins.filter builtins.isString (
         1647|         builtins.split (escapeRegex (toString sep)) (toString s)
             |                                                      ^
         1648|       );

       … while calling the 'readFile' builtin
         at /nix/store/2b3nkyn7grjkixvmflcx2nr41i9mblln-source/lib/util.nix:99:31:
           98|     let
           99|       without-ifd = fromYaml (builtins.readFile yaml);
             |                               ^
          100|       with-ifd = builtins.fromJSON (builtins.readFile (yaml2json yaml));

       … while realising the context of a path

       error: cannot coerce null to a string: null
```
