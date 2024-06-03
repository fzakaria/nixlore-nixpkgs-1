From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF: add cloudHypervisorSupport
Date: Mon, 03 Jun 2024 16:02:11 +0000
Message-ID: <297475.c2145589501@nixpkgs.nixlore.dev>
In-Reply-To: <297475@nixpkgs.nixlore.dev>
References: <297475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297475#issuecomment-2145589501
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR seems to have broken `i686-linux` VM tests, failing with
```
$ nix-instantiate --expr 'with import ./. { system = "i686-linux"; }; nixosTest { name = "empty"; nodes.machine = {}; testScript = ""; }' --show-trace
[...]
       at /home/user/h/nixpkgs/pkgs/applications/virtualization/OVMF/default.nix:74:1:
error: assertion '((platformSpecific) ? "${cpuName}")' failed`
```
Error and trace
```
error:
       … while evaluating the attribute 'drvPath'
         at /home/user/h/nixpkgs/lib/customisation.nix:268:7:
          267|     in commonAttrs // {
          268|       drvPath = assert condition; drv.drvPath;
             |       ^
          269|       outPath = assert condition; drv.outPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'vm-test-run-empty'
         whose name attribute is located at /home/user/h/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'buildCommand' of derivation 'vm-test-run-empty'
         at /home/user/h/nixpkgs/nixos/lib/testing/run.nix:48:7:
           47|
           48|       buildCommand = ''
             |       ^
           49|         mkdir -p $out

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:19:19:
           18|       value = commonAttrs // {
           19|         outPath = builtins.getAttr outputName strict;
             |                   ^
           20|         drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'nixos-test-driver-empty'
         whose name attribute is located at /home/user/h/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'buildCommand' of derivation 'nixos-test-driver-empty'
         at /home/user/h/nixpkgs/pkgs/build-support/trivial-builders/default.nix:68:17:
           67|         enableParallelBuilding = true;
           68|         inherit buildCommand name;
             |                 ^
           69|         passAsFile = [ "buildCommand" ]

       … while calling the 'toString' builtin
         at /home/user/h/nixpkgs/nixos/lib/testing/driver.nix:59:38:
           58|
           59|         vmStartScripts=($(for i in ${toString vms}; do echo $i/bin/run-*-vm; done))
             |                                      ^
           60|

       … while evaluating the first argument passed to builtins.toString

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:19:19:
           18|       value = commonAttrs // {
           19|         outPath = builtins.getAttr outputName strict;
             |                   ^
           20|         drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'nixos-vm'
         whose name attribute is located at /home/user/h/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'buildCommand' of derivation 'nixos-vm'
         at /home/user/h/nixpkgs/pkgs/build-support/trivial-builders/default.nix:68:17:
           67|         enableParallelBuilding = true;
           68|         inherit buildCommand name;
             |                 ^
           69|         passAsFile = [ "buildCommand" ]

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:19:19:
           18|       value = commonAttrs // {
           19|         outPath = builtins.getAttr outputName strict;
             |                   ^
           20|         drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'run-nixos-vm'
         whose name attribute is located at /home/user/h/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'text' of derivation 'run-nixos-vm'
         at /home/user/h/nixpkgs/pkgs/build-support/trivial-builders/default.nix:103:17:
          102|       ({
          103|         inherit text executable checkPhase allowSubstitutes preferLocalBuild;
             |                 ^
          104|         passAsFile = [ "text" ]

       … while calling the 'concatStringsSep' builtin
         at /home/user/h/nixpkgs/nixos/modules/virtualisation/qemu-vm.nix:256:13:
          255|           ${drivesCmdLine config.virtualisation.qemu.drives} \
          256|           ${concatStringsSep " \\\n    " config.virtualisation.qemu.options} \
             |             ^
          257|           $QEMU_OPTS \

       … from call site
         at /home/user/h/nixpkgs/nixos/modules/virtualisation/qemu-vm.nix:256:42:
          255|           ${drivesCmdLine config.virtualisation.qemu.drives} \
          256|           ${concatStringsSep " \\\n    " config.virtualisation.qemu.options} \
             |                                          ^
          257|           $QEMU_OPTS \

       … while calling anonymous lambda
         at /home/user/h/nixpkgs/lib/attrsets.nix:749:18:
          748|         mapAttrs
          749|           (name: value:
             |                  ^
          750|             if isAttrs value && cond value

       … from call site
         at /home/user/h/nixpkgs/lib/attrsets.nix:752:18:
          751|             then recurse (path ++ [ name ]) value
          752|             else f (path ++ [ name ]) value);
             |                  ^
          753|     in

       … while calling anonymous lambda
         at /home/user/h/nixpkgs/lib/modules.nix:242:72:
          241|           # For definitions that have an associated option
          242|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          243|

       … while evaluating the attribute 'value'
         at /home/user/h/nixpkgs/lib/modules.nix:809:9:
          808|     in warnDeprecation opt //
          809|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          810|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `nodes.machine.virtualisation.qemu.options':

       … while evaluating the attribute 'mergedValue'
         at /home/user/h/nixpkgs/lib/modules.nix:844:5:
          843|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          844|     mergedValue =
             |     ^
          845|       if isDefined then

       … while evaluating a branch condition
         at /home/user/h/nixpkgs/lib/modules.nix:845:7:
          844|     mergedValue =
          845|       if isDefined then
             |       ^
          846|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal

       … while evaluating the attribute 'values'
         at /home/user/h/nixpkgs/lib/modules.nix:838:9:
          837|       in {
          838|         values = defs''';
             |         ^
          839|         inherit (defs'') highestPrio;

       … while evaluating a branch condition
         at /home/user/h/nixpkgs/lib/modules.nix:834:11:
          833|           # Avoid sorting if we don't have to.
          834|           if any (def: def.value._type or "" == "order") defs''.values
             |           ^
          835|           then sortProperties defs''.values

       … while calling the 'any' builtin
         at /home/user/h/nixpkgs/lib/modules.nix:834:14:
          833|           # Avoid sorting if we don't have to.
          834|           if any (def: def.value._type or "" == "order") defs''.values
             |              ^
          835|           then sortProperties defs''.values

       … while evaluating the attribute 'values'
         at /home/user/h/nixpkgs/lib/modules.nix:937:7:
          936|     in {
          937|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
          938|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /home/user/h/nixpkgs/lib/modules.nix:937:16:
          936|     in {
          937|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |                ^
          938|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /home/user/h/nixpkgs/lib/modules.nix:824:17:
          823|         # Process mkMerge and mkIf properties.
          824|         defs' = concatMap (m:
             |                 ^
          825|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while calling anonymous lambda
         at /home/user/h/nixpkgs/lib/modules.nix:824:28:
          823|         # Process mkMerge and mkIf properties.
          824|         defs' = concatMap (m:
             |                            ^
          825|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while calling the 'map' builtin
         at /home/user/h/nixpkgs/lib/modules.nix:825:11:
          824|         defs' = concatMap (m:
          825|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |           ^
          826|         ) defs;

       … while evaluating definitions from `/home/user/h/nixpkgs/nixos/modules/virtualisation/qemu-vm.nix':

       … from call site
         at /home/user/h/nixpkgs/lib/modules.nix:825:137:
          824|         defs' = concatMap (m:
          825|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          826|         ) defs;

       … while calling 'dischargeProperties'
         at /home/user/h/nixpkgs/lib/modules.nix:896:25:
          895|   */
          896|   dischargeProperties = def:
             |                         ^
          897|     if def._type or "" == "merge" then

       … while calling the 'concatMap' builtin
         at /home/user/h/nixpkgs/lib/modules.nix:898:7:
          897|     if def._type or "" == "merge" then
          898|       concatMap dischargeProperties def.contents
             |       ^
          899|     else if def._type or "" == "if" then

       … while calling 'dischargeProperties'
         at /home/user/h/nixpkgs/lib/modules.nix:896:25:
          895|   */
          896|   dischargeProperties = def:
             |                         ^
          897|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /home/user/h/nixpkgs/lib/modules.nix:900:7:
          899|     else if def._type or "" == "if" then
          900|       if isBool def.condition then
             |       ^
          901|         if def.condition then

       … while calling the 'isBool' builtin
         at /home/user/h/nixpkgs/lib/modules.nix:900:10:
          899|     else if def._type or "" == "if" then
          900|       if isBool def.condition then
             |          ^
          901|         if def.condition then

       … while evaluating the attribute 'condition'
         at /home/user/h/nixpkgs/lib/modules.nix:1001:15:
         1000|     { _type = "if";
         1001|       inherit condition content;
             |               ^
         1002|     };

       … in the right operand of the AND (&&) operator
         at /home/user/h/nixpkgs/nixos/modules/virtualisation/qemu-vm.nix:1186:45:
         1185|       ])
         1186|       (mkIf (pkgs.stdenv.hostPlatform.isx86 && cfg.efi.OVMF.systemManagementModeRequired) [
             |                                             ^
         1187|         "-machine" "q35,smm=on"

       … from call site
         at /home/user/h/nixpkgs/nixos/modules/virtualisation/qemu-vm.nix:1186:48:
         1185|       ])
         1186|       (mkIf (pkgs.stdenv.hostPlatform.isx86 && cfg.efi.OVMF.systemManagementModeRequired) [
             |                                                ^
         1187|         "-machine" "q35,smm=on"

       … while calling anonymous lambda
         at /home/user/h/nixpkgs/lib/attrsets.nix:749:18:
          748|         mapAttrs
          749|           (name: value:
             |                  ^
          750|             if isAttrs value && cond value

       … from call site
         at /home/user/h/nixpkgs/lib/attrsets.nix:752:18:
          751|             then recurse (path ++ [ name ]) value
          752|             else f (path ++ [ name ]) value);
             |                  ^
          753|     in

       … while calling anonymous lambda
         at /home/user/h/nixpkgs/lib/modules.nix:242:72:
          241|           # For definitions that have an associated option
          242|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          243|

       … while evaluating the attribute 'value'
         at /home/user/h/nixpkgs/lib/modules.nix:809:9:
          808|     in warnDeprecation opt //
          809|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          810|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `nodes.machine.virtualisation.efi.OVMF':

       … while evaluating the attribute 'mergedValue'
         at /home/user/h/nixpkgs/lib/modules.nix:844:5:
          843|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          844|     mergedValue =
             |     ^
          845|       if isDefined then

       … while evaluating a branch condition
         at /home/user/h/nixpkgs/lib/modules.nix:845:7:
          844|     mergedValue =
          845|       if isDefined then
             |       ^
          846|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal

       … while evaluating the attribute 'values'
         at /home/user/h/nixpkgs/lib/modules.nix:838:9:
          837|       in {
          838|         values = defs''';
             |         ^
          839|         inherit (defs'') highestPrio;

       … while evaluating a branch condition
         at /home/user/h/nixpkgs/lib/modules.nix:834:11:
          833|           # Avoid sorting if we don't have to.
          834|           if any (def: def.value._type or "" == "order") defs''.values
             |           ^
          835|           then sortProperties defs''.values

       … while calling the 'any' builtin
         at /home/user/h/nixpkgs/lib/modules.nix:834:14:
          833|           # Avoid sorting if we don't have to.
          834|           if any (def: def.value._type or "" == "order") defs''.values
             |              ^
          835|           then sortProperties defs''.values

       … while calling anonymous lambda
         at /home/user/h/nixpkgs/lib/modules.nix:834:19:
          833|           # Avoid sorting if we don't have to.
          834|           if any (def: def.value._type or "" == "order") defs''.values
             |                   ^
          835|           then sortProperties defs''.values

       … while evaluating the attribute 'value._type'
         at /home/user/h/nixpkgs/lib/modules.nix:935:73:
          934|       highestPrio = foldl' (prio: def: min (getPrio def) prio) 9999 defs;
          935|       strip = def: if def.value._type or "" == "override" then def // { value = def.value.content; } else def;
             |                                                                         ^
          936|     in {

       … while evaluating the attribute 'value.content'
         at /home/user/h/nixpkgs/lib/modules.nix:1016:24:
         1015|     { _type = "override";
         1016|       inherit priority content;
             |                        ^
         1017|     };

       … while evaluating the attribute 'default'
         at /home/user/h/nixpkgs/nixos/modules/virtualisation/qemu-vm.nix:878:9:
          877|         type = types.package;
          878|         default = (pkgs.OVMF.override {
             |         ^
          879|           secureBoot = cfg.useSecureBoot;

       … while evaluating the attribute 'OVMF.override'
         at /home/user/h/nixpkgs/pkgs/top-level/all-packages.nix:26705:3:
        26704|
        26705|   OVMF = callPackage ../applications/virtualization/OVMF {
             |   ^
        26706|     inherit (python3Packages) pexpect;

       … from call site
         at /home/user/h/nixpkgs/pkgs/top-level/all-packages.nix:26705:10:
        26704|
        26705|   OVMF = callPackage ../applications/virtualization/OVMF {
             |          ^
        26706|     inherit (python3Packages) pexpect;

       … while calling 'callPackageWith'
         at /home/user/h/nixpkgs/lib/customisation.nix:153:35:
          152|   */
          153|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          154|     let

       … while calling a functor (an attribute set with a '__functor' attribute)
         at /home/user/h/nixpkgs/lib/customisation.nix:205:13:
          204|     in if missingArgs == {}
          205|        then makeOverridable f allArgs
             |             ^
          206|        # This needs to be an abort so it can't be caught with `builtins.tryEval`,

       … from call site
         at /home/user/h/nixpkgs/lib/trivial.nix:425:7:
          424|     { # TODO: Should we add call-time "type" checking like built in?
          425|       __functor = self: f;
             |       ^
          426|       __functionArgs = args;

       … while calling anonymous lambda
         at /home/user/h/nixpkgs/lib/customisation.nix:96:17:
           95|     in
           96|     mirrorArgs (origArgs:
             |                 ^
           97|     let

       … while evaluating a branch condition
         at /home/user/h/nixpkgs/lib/customisation.nix:108:7:
          107|     in
          108|       if isAttrs result then
             |       ^
          109|         result // {

       … while calling the 'isAttrs' builtin
         at /home/user/h/nixpkgs/lib/customisation.nix:108:10:
          107|     in
          108|       if isAttrs result then
             |          ^
          109|         result // {

       … from call site
         at /home/user/h/nixpkgs/lib/customisation.nix:98:16:
           97|     let
           98|       result = f origArgs;
             |                ^
           99|

       … while calling anonymous lambda
         at /home/user/h/nixpkgs/pkgs/applications/virtualization/OVMF/default.nix:1:1:
            1| { stdenv, nixosTests, lib, edk2, util-linux, nasm, acpica-tools, llvmPackages
             | ^
            2| , fetchurl, python3, pexpect, xorriso, qemu, dosfstools, mtools

       error: assertion '((platformSpecific) ? "${cpuName}")' failed
       at /home/user/h/nixpkgs/pkgs/applications/virtualization/OVMF/default.nix:74:1:
           73|
           74| assert platformSpecific ? ${cpuName};
             | ^
           75| assert msVarsTemplate -> fdSize4MB;
```
Found in https://github.com/NixOS/nix/pull/10835
