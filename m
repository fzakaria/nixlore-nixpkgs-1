From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/users-groups: eval breaks with xonsh on RISC-V
Date: Sat, 10 May 2025 02:13:59 +0000
Message-ID: <405757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405757
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

This line pulls xonsh in for evaluation:
https://github.com/NixOS/nixpkgs/blob/374e6bcc403e02a35e07b650463c01a52b13a7c8/nixos/modules/config/users-groups.nix#L1178

As dependencies for xonsh require GHC and GHC does not support RISC-V, it fails to eval.

### Steps to reproduce

Try to eval a native RISC-V system

### Expected behaviour

Eval should work

### Screenshots

_No response_

### Relevant log output
```console
error:
       … from call site
         at «string»:1:1:
            1| nixosConfigurations.jegan.config.system.build.toplevel
             | ^

       … while calling anonymous lambda
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/lib/attrsets.nix:1529:14:
         1528|         zipAttrsWith (
         1529|           n: values:
             |              ^
         1530|           let

       … while calling the 'head' builtin
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/lib/attrsets.nix:1534:13:
         1533|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1534|             head values
             |             ^
         1535|           else

       … while calling anonymous lambda
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/lib/attrsets.nix:1182:17:
         1181|         mapAttrs (
         1182|           name: value:
             |                 ^
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/lib/attrsets.nix:1183:85:
         1182|           name: value:
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1184|         );

       … while calling anonymous lambda
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/lib/modules.nix:273:71:
          272|           # For definitions that have an associated option
          273|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          274|

       … while evaluating the attribute 'value'
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/lib/modules.nix:1084:7:
         1083|     // {
         1084|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1085|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/lib/modules.nix:1131:5:
         1130|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1131|     mergedValue =
             |     ^
         1132|       if isDefined then

       … while evaluating a branch condition
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/lib/modules.nix:1132:7:
         1131|     mergedValue =
         1132|       if isDefined then
             |       ^
         1133|         if all (def: type.check def.value) defsFinal then

       … while evaluating the attribute 'values'
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/lib/modules.nix:1125:9:
         1124|       {
         1125|         values = defs''';
             |         ^
         1126|         inherit (defs'') highestPrio;

       … while evaluating a branch condition
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/lib/modules.nix:1119:11:
         1118|           # Avoid sorting if we don't have to.
         1119|           if any (def: def.value._type or "" == "order") defs''.values then
             |           ^
         1120|             sortProperties defs''.values

       … while calling the 'any' builtin
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/lib/modules.nix:1119:14:
         1118|           # Avoid sorting if we don't have to.
         1119|           if any (def: def.value._type or "" == "order") defs''.values then
             |              ^
         1120|             sortProperties defs''.values

       … while evaluating the attribute 'values'
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/lib/modules.nix:1252:7:
         1251|     {
         1252|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |       ^
         1253|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/lib/modules.nix:1252:16:
         1251|     {
         1252|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |                ^
         1253|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/lib/modules.nix:1099:17:
         1098|         # Process mkMerge and mkIf properties.
         1099|         defs' = concatMap (
             |                 ^
         1100|           m:

       … while calling anonymous lambda
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/lib/modules.nix:1100:11:
         1099|         defs' = concatMap (
         1100|           m:
             |           ^
         1101|           map (

       … while calling the 'map' builtin
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/lib/modules.nix:1101:11:
         1100|           m:
         1101|           map (
             |           ^
         1102|             value:

       … while evaluating definitions from `/nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/nixos/modules/system/activation/top-level.nix':

       … from call site
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/lib/modules.nix:1110:80:
         1109|               }
         1110|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1111|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/lib/modules.nix:1203:5:
         1202|   dischargeProperties =
         1203|     def:
             |     ^
         1204|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/lib/modules.nix:1204:5:
         1203|     def:
         1204|     if def._type or "" == "merge" then
             |     ^
         1205|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/lib/modules.nix:770:21:
          769|             inherit (module) file;
          770|             inherit value;
             |                     ^
          771|           }) module.config

       … while evaluating a branch condition
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/nixos/modules/system/activation/top-level.nix:84:5:
           83|   baseSystemAssertWarn =
           84|     if failedAssertions != [ ] then
             |     ^
           85|       throw "\nFailed assertions:\n${concatStringsSep "\n" (map (x: "- ${x}") failedAssertions)}"

       … while calling the 'map' builtin
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/nixos/modules/system/activation/top-level.nix:81:22:
           80|
           81|   failedAssertions = map (x: x.message) (filter (x: !x.assertion) config.assertions);
             |                      ^
           82|

       … while calling the 'filter' builtin
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/nixos/modules/system/activation/top-level.nix:81:42:
           80|
           81|   failedAssertions = map (x: x.message) (filter (x: !x.assertion) config.assertions);
             |                                          ^
           82|

       … while calling anonymous lambda
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/nixos/modules/system/activation/top-level.nix:81:50:
           80|
           81|   failedAssertions = map (x: x.message) (filter (x: !x.assertion) config.assertions);
             |                                                  ^
           82|

       … in the argument of the not operator
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/nixos/modules/system/activation/top-level.nix:81:54:
           80|
           81|   failedAssertions = map (x: x.message) (filter (x: !x.assertion) config.assertions);
             |                                                      ^
           82|

       … while evaluating the attribute 'assertion'
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/nixos/modules/config/users-groups.nix:1160:17:
         1159|               (shell: {
         1160|                 assertion =
             |                 ^
         1161|                   !user.ignoreShellProgramCheck

       … in the right operand of the IMPL (->) operator
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/nixos/modules/config/users-groups.nix:1162:19:
         1161|                   !user.ignoreShellProgramCheck
         1162|                   -> (user.shell == pkgs.${shell})
             |                   ^
         1163|                   -> (config.programs.${shell}.enable == true);

       … in the left operand of the IMPL (->) operator
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/nixos/modules/config/users-groups.nix:1163:19:
         1162|                   -> (user.shell == pkgs.${shell})
         1163|                   -> (config.programs.${shell}.enable == true);
             |                   ^
         1164|                 message = ''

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

       … while evaluating derivation 'xonsh-0.19.4'
         whose name attribute is located at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/pkgs/stdenv/generic/make-derivation.nix:439:13

       … while evaluating attribute 'buildCommand' of derivation 'xonsh-0.19.4'
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … while evaluating the attribute 'out.outPath'
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/lib/customisation.nix:400:13:
          399|               drv.${outputName}.drvPath;
          400|             outPath =
             |             ^
          401|               assert condition;

       … while evaluating the attribute 'out.outPath'
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/lib/customisation.nix:400:13:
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

       … while evaluating derivation 'python3.12-xonsh-0.19.4'
         whose name attribute is located at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/pkgs/stdenv/generic/make-derivation.nix:439:13

       … while evaluating attribute 'nativeBuildInputs' of derivation 'python3.12-xonsh-0.19.4'
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/pkgs/stdenv/generic/make-derivation.nix:491:13:
          490|             depsBuildBuild = elemAt (elemAt dependencies 0) 0;
          491|             nativeBuildInputs = elemAt (elemAt dependencies 0) 1;
             |             ^
          492|             depsBuildTarget = elemAt (elemAt dependencies 0) 2;

       … while evaluating the attribute 'out.outPath'
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/lib/customisation.nix:400:13:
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

       … while evaluating derivation 'python3.12-pip-25.0.1'
         whose name attribute is located at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/pkgs/stdenv/generic/make-derivation.nix:439:13

       … while evaluating attribute 'nativeBuildInputs' of derivation 'python3.12-pip-25.0.1'
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/pkgs/stdenv/generic/make-derivation.nix:491:13:
          490|             depsBuildBuild = elemAt (elemAt dependencies 0) 0;
          491|             nativeBuildInputs = elemAt (elemAt dependencies 0) 1;
             |             ^
          492|             depsBuildTarget = elemAt (elemAt dependencies 0) 2;

       … while evaluating the attribute 'out.outPath'
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/lib/customisation.nix:400:13:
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

       … while evaluating derivation 'python3.12-sphinx-issues-3.0.1'
         whose name attribute is located at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/pkgs/stdenv/generic/make-derivation.nix:439:13

       … while evaluating attribute 'nativeBuildInputs' of derivation 'python3.12-sphinx-issues-3.0.1'
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/pkgs/stdenv/generic/make-derivation.nix:491:13:
          490|             depsBuildBuild = elemAt (elemAt dependencies 0) 0;
          491|             nativeBuildInputs = elemAt (elemAt dependencies 0) 1;
             |             ^
          492|             depsBuildTarget = elemAt (elemAt dependencies 0) 2;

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

       … while evaluating derivation 'pandoc-cli-3.6'
         whose name attribute is located at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/pkgs/stdenv/generic/make-derivation.nix:439:13

       … while evaluating attribute 'buildInputs' of derivation 'pandoc-cli-3.6'
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/pkgs/stdenv/generic/make-derivation.nix:494:13:
          493|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          494|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          495|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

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

       … while evaluating derivation 'file-embed-0.0.16.0'
         whose name attribute is located at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/pkgs/stdenv/generic/make-derivation.nix:439:13

       … while evaluating attribute 'depsBuildBuild' of derivation 'file-embed-0.0.16.0'
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/pkgs/stdenv/generic/make-derivation.nix:490:13:
          489|
          490|             depsBuildBuild = elemAt (elemAt dependencies 0) 0;
             |             ^
          491|             nativeBuildInputs = elemAt (elemAt dependencies 0) 1;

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

       … while evaluating derivation 'ghc-9.8.4'
         whose name attribute is located at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/pkgs/stdenv/generic/make-derivation.nix:439:13

       … while evaluating attribute 'disallowedReferences' of derivation 'ghc-9.8.4'
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/pkgs/stdenv/generic/make-derivation.nix:181:7:
          180|     optionalAttrs (attrs ? disallowedReferences) {
          181|       disallowedReferences = map unsafeDerivationToUntrackedOutpath attrs.disallowedReferences;
             |       ^
          182|     }

       … while calling 'unsafeDerivationToUntrackedOutpath'
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/pkgs/stdenv/generic/make-derivation.nix:154:5:
          153|   unsafeDerivationToUntrackedOutpath =
          154|     drv:
             |     ^
          155|     if isDerivation drv && (!drv.__contentAddressed or false) then

       … while calling the 'unsafeDiscardStringContext' builtin
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/pkgs/stdenv/generic/make-derivation.nix:156:7:
          155|     if isDerivation drv && (!drv.__contentAddressed or false) then
          156|       builtins.unsafeDiscardStringContext drv.outPath
             |       ^
          157|     else

       … while evaluating the attribute 'outPath'
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/lib/customisation.nix:421:7:
          420|         drv.drvPath;
          421|       outPath =
             |       ^
          422|         assert condition;

       … in the condition of the assert statement
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/lib/customisation.nix:422:9:
          421|       outPath =
          422|         assert condition;
             |         ^
          423|         drv.outPath;

       … while evaluating the attribute 'handled'
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/pkgs/stdenv/generic/check-meta.nix:624:9:
          623|         # or, alternatively, just output a warning message.
          624|         handled = (
             |         ^
          625|           if valid == "yes" then

       … from call site
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/pkgs/stdenv/generic/check-meta.nix:628:14:
          627|           else if valid == "no" then
          628|             (handleEvalIssue { inherit meta attrs; } { inherit (validity) reason errormsg; })
             |              ^
          629|           else if valid == "warn" then

       … while calling 'handleEvalIssue'
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/pkgs/stdenv/generic/check-meta.nix:290:5:
          289|     { meta, attrs }:
          290|     {
             |     ^
          291|       reason,

       … while calling the 'throw' builtin
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/pkgs/stdenv/generic/check-meta.nix:307:5:
          306|     in
          307|     handler msg;
             |     ^
          308|

       … from call site
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/pkgs/stdenv/generic/check-meta.nix:300:26:
          299|           ''
          300|             Package ‘${getNameWithVersion attrs}’ in ${pos_str meta} ${errormsg}, refusing to evaluate.
             |                          ^
          301|

       … while calling 'getNameWithVersion'
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/pkgs/stdenv/generic/check-meta.nix:54:5:
           53|   getNameWithVersion =
           54|     attrs: attrs.name or ("${attrs.pname or "«name-missing»"}-${attrs.version or "«version-missing»"}");
             |     ^
           55|

       … while evaluating the attribute 'pname'
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/pkgs/development/compilers/ghc/9.6.3-binary.nix:222:3:
          221|   inherit version;
          222|   pname = "ghc-binary${binDistUsed.variantSuffix}";
             |   ^
          223|

       … while evaluating the attribute 'defaultLibc.riscv64-linux'
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/pkgs/development/compilers/ghc/9.6.3-binary.nix:52:5:
           51|     # nixpkgs uses for the respective system.
           52|     defaultLibc = {
             |     ^
           53|       i686-linux = {

       … while calling the 'throw' builtin
         at /nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source/pkgs/development/compilers/ghc/9.6.3-binary.nix:186:11:
          185|     ghcBinDists.${distSetName}.${stdenv.hostPlatform.system}
          186|       or (throw "cannot bootstrap GHC on this platform ('${stdenv.hostPlatform.system}' with libc '${distSetName}')");
             |           ^
          187|

       error: cannot bootstrap GHC on this platform ('riscv64-linux' with libc 'defaultLibc')
```
### Additional context

_No response_

### System metadata

 - system: `"riscv64-linux"`
 - host os: `Linux 6.14.5, NixOS, 25.05 (Warbler), 25.05.20250506.72ec443`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/z2c2k26b8x374j0g0sh7rrj9abwhm8y4-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/405757
