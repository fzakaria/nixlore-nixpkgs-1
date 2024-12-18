From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: jetbrains.plugins.addPlugins fail with error: Jetbrains IDEs with build 241.17890.1 are not in nixpkgs. Try update_plugins.py with --with-build
Date: Wed, 18 Dec 2024 04:05:42 +0000
Message-ID: <366062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366062
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. Have the following in your `systemPackages`:
```nix
    (jetbrains.plugins.addPlugins jetbrains.clion ["github-copilot"])
    (jetbrains.plugins.addPlugins jetbrains.idea-community ["github-copilot"])
    (jetbrains.plugins.addPlugins jetbrains.rider ["github-copilot" "nixidea"])
    (jetbrains.plugins.addPlugins jetbrains.rust-rover ["github-copilot"])
```
## Build log

Build Log
```
> sudo nixos-rebuild switch --show-trace
building Nix...
building the system configuration...
error:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/default.nix:1:277:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:35596:
       … while calling the 'head' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:35741:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:27631:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:27748:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:9031:
       … while evaluating the attribute 'value'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:33591:
       … while evaluating the option `system.build.toplevel':

       … while evaluating the attribute 'mergedValue'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:34959:
       … while evaluating a branch condition
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:34979:
       … while evaluating the attribute 'values'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:34766:
       … while evaluating a branch condition
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:34612:
       … while calling the 'any' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:34615:
       … while evaluating the attribute 'values'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:38484:
       … while calling the 'concatMap' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:38493:
       … while calling the 'concatMap' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:34231:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:34242:
       … while calling the 'map' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:34255:
       … while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix':

       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:34372:
       … while calling 'dischargeProperties'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:37119:
       … while evaluating a branch condition
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:37128:
       … while evaluating the attribute 'value'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:24665:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix:1:2760:
       … while calling 'showWarnings'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/trivial.nix:1:16786:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/trivial.nix:1:16791:
       … while calling 'foldr'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:1:1920:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:1:2069:
       … while calling 'fold''
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:1:1973:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix:1:2057:
       … while calling 'mkDerivation'
         at /nix/store/7l0qs803mn9m9pxzwj883fdlmlh37w71-nixos-24.11/nixos/pkgs/stdenv/generic/make-derivation.nix:64:5:
           63|   mkDerivation =
           64|     fnOrAttrs:
             |     ^
           65|       if builtins.isFunction fnOrAttrs

       … while evaluating a branch condition
         at /nix/store/7l0qs803mn9m9pxzwj883fdlmlh37w71-nixos-24.11/nixos/pkgs/stdenv/generic/make-derivation.nix:65:7:
           64|     fnOrAttrs:
           65|       if builtins.isFunction fnOrAttrs
             |       ^
           66|       then makeDerivationExtensible fnOrAttrs

       … while calling the 'isFunction' builtin
         at /nix/store/7l0qs803mn9m9pxzwj883fdlmlh37w71-nixos-24.11/nixos/pkgs/stdenv/generic/make-derivation.nix:65:10:
           64|     fnOrAttrs:
           65|       if builtins.isFunction fnOrAttrs
             |          ^
           66|       then makeDerivationExtensible fnOrAttrs

       … in the right operand of the update (//) operator
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix:1:2438:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix:1:2441:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:27631:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:27748:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:9031:
       … while evaluating the attribute 'value'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:33591:
       … while evaluating the option `system.systemBuilderArgs':

       … while evaluating the attribute 'mergedValue'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:34959:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:35055:
       … while calling 'merge'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:1:19811:
       … while calling the 'mapAttrs' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:1:19825:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:1:19851:
       … while calling 'filterAttrs'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:15891:
       … while calling the 'removeAttrs' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:15900:
       … while calling the 'filter' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:15917:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:15925:
       … in the argument of the not operator
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:15933:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:15933:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:1:19867:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:15943:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:1:19902:
       … while evaluating the attribute 'optionalValue'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:35609:
       … while evaluating a branch condition
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:35631:
       (8 duplicate frames omitted)

       … while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activatable-system.nix':

       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:34372:
       … while calling 'dischargeProperties'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:37119:
       … while evaluating a branch condition
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:37128:
       … while evaluating the attribute 'value'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:1:20091:
       … while evaluating the attribute 'system.activationScripts.script'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activation-script.nix:1:4365:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activation-script.nix:1:4374:
       … while calling 'systemActivationScript'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activation-script.nix:1:422:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activation-script.nix:1:1569:
       … while calling 'textClosureMap'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings-with-deps.nix:1:2263:
       … while calling the 'concatStringsSep' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings-with-deps.nix:1:2274:
       … while calling 'id'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/trivial.nix:1:463:
       … while evaluating the attribute 'text'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activation-script.nix:1:152:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activation-script.nix:1:234:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:27631:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:27748:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:9031:
       … while evaluating the attribute 'value'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:33591:
       … while evaluating the option `system.activationScripts.etc.text':

       (10 duplicate frames omitted)

       … while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc-activation.nix':

       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:34372:
       … while calling 'dischargeProperties'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:37119:
       … while evaluating a branch condition
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:37128:
       … while evaluating the attribute 'value'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:24665:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc-activation.nix:1:197:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:35596:
       … while calling the 'head' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:35741:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:1:21175:
       … while evaluating the attribute 'optionalValue.value'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:35609:
       (9 duplicate frames omitted)

       … while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc.nix':

       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:34372:
       … while calling 'dischargeProperties'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:37119:
       … while evaluating a branch condition
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:37128:
       … while evaluating the attribute 'value'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:1:21517:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:6544:
       … while calling 'atDepth'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:6464:
       … while evaluating the attribute 'value'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:24665:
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
         whose name attribute is located at /nix/store/7l0qs803mn9m9pxzwj883fdlmlh37w71-nixos-24.11/nixos/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'buildCommand' of derivation 'etc'
         at /nix/store/7l0qs803mn9m9pxzwj883fdlmlh37w71-nixos-24.11/nixos/pkgs/build-support/trivial-builders/default.nix:59:17:
           58|         enableParallelBuilding = true;
           59|         inherit buildCommand name;
             |                 ^
           60|         passAsFile = [ "buildCommand" ]

       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc.nix:1:1474:
       … while calling 'concatMapStringsSep'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings.nix:1:3621:
       … while calling the 'concatStringsSep' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings.nix:1:3627:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc.nix:1:1515:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc.nix:1:1535:
       … while calling 'concatMapStringsSep'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings.nix:1:3621:
       … while calling the 'concatStringsSep' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings.nix:1:3627:
       … while calling 'escapeShellArg'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings.nix:1:20784:
       … while evaluating a branch condition
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings.nix:1:20839:
       … while calling the 'match' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings.nix:1:20842:
       … while evaluating the second argument passed to builtins.match

       … while calling the 'toString' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings.nix:1:20812:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc.nix:1:1663:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:27631:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:27748:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:9031:
       … while evaluating the attribute 'value'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:33591:
       … while evaluating the option `environment.etc.dbus-1.source':

       … while evaluating the attribute 'mergedValue'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:34959:
       … while evaluating a branch condition
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:35005:
       … while calling the 'all' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:35008:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:35013:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:35018:
       … while calling 'check'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:1:17855:
       … in the right operand of the AND (&&) operator
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:1:17873:
       … while calling the 'substring' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:1:17876:
       … while calling the 'toString' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:1:17900:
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
         whose name attribute is located at /nix/store/7l0qs803mn9m9pxzwj883fdlmlh37w71-nixos-24.11/nixos/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'serviceDirectories' of derivation 'dbus-1'
         at /nix/store/7l0qs803mn9m9pxzwj883fdlmlh37w71-nixos-24.11/nixos/pkgs/development/libraries/dbus/make-dbus-conf.nix:19:13:
           18|   {
           19|     inherit serviceDirectories suidHelper apparmor;
             |             ^
           20|     preferLocalBuild = true;

       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:1:18520:
       … while evaluating the attribute 'value'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:35651:
       (10 duplicate frames omitted)

       … while evaluating derivation 'system-path'
         whose name attribute is located at /nix/store/7l0qs803mn9m9pxzwj883fdlmlh37w71-nixos-24.11/nixos/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'passAsFile' of derivation 'system-path'
         at /nix/store/7l0qs803mn9m9pxzwj883fdlmlh37w71-nixos-24.11/nixos/pkgs/build-support/trivial-builders/default.nix:60:9:
           59|         inherit buildCommand name;
           60|         passAsFile = [ "buildCommand" ]
             |         ^
           61|           ++ (derivationArgs.passAsFile or [ ]);

       … while evaluating the attribute 'passAsFile'
         at /nix/store/7l0qs803mn9m9pxzwj883fdlmlh37w71-nixos-24.11/nixos/pkgs/build-support/buildenv/default.nix:107:7:
          106|       # XXX: The size is somewhat arbitrary
          107|       passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |       ^
          108|     }

       … while evaluating a branch condition
         at /nix/store/7l0qs803mn9m9pxzwj883fdlmlh37w71-nixos-24.11/nixos/pkgs/build-support/buildenv/default.nix:107:20:
          106|       # XXX: The size is somewhat arbitrary
          107|       passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                    ^
          108|     }

       … in the argument of the not operator
         at /nix/store/7l0qs803mn9m9pxzwj883fdlmlh37w71-nixos-24.11/nixos/pkgs/build-support/buildenv/default.nix:107:50:
          106|       # XXX: The size is somewhat arbitrary
          107|       passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                                                  ^
          108|     }

       … while calling the 'lessThan' builtin
         at /nix/store/7l0qs803mn9m9pxzwj883fdlmlh37w71-nixos-24.11/nixos/pkgs/build-support/buildenv/default.nix:107:50:
          106|       # XXX: The size is somewhat arbitrary
          107|       passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                                                  ^
          108|     }

       … while calling the 'stringLength' builtin
         at /nix/store/7l0qs803mn9m9pxzwj883fdlmlh37w71-nixos-24.11/nixos/pkgs/build-support/buildenv/default.nix:107:23:
          106|       # XXX: The size is somewhat arbitrary
          107|       passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                       ^
          108|     }

       … while calling the 'toJSON' builtin
         at /nix/store/7l0qs803mn9m9pxzwj883fdlmlh37w71-nixos-24.11/nixos/pkgs/build-support/buildenv/default.nix:102:14:
          101|         ;
          102|       pkgs = builtins.toJSON chosenOutputs;
             |              ^
          103|       extraPathsFrom = lib.optional includeClosures (writeClosure pathsForClosure);

       … while evaluating list element at index 19

       … while evaluating attribute 'paths'
         at /nix/store/7l0qs803mn9m9pxzwj883fdlmlh37w71-nixos-24.11/nixos/pkgs/build-support/buildenv/default.nix:64:7:
           63|     chosenOutputs = map (drv: {
           64|       paths =
             |       ^
           65|         # First add the usual output(s): respect if user has chosen explicitly,

       … while evaluating list element at index 0
         at /nix/store/7l0qs803mn9m9pxzwj883fdlmlh37w71-nixos-24.11/nixos/pkgs/build-support/buildenv/default.nix:64:7:
           63|     chosenOutputs = map (drv: {
           64|       paths =
             |       ^
           65|         # First add the usual output(s): respect if user has chosen explicitly,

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

       … while evaluating derivation 'idea-community-with-plugins-2024.1.3'
         whose name attribute is located at /nix/store/7l0qs803mn9m9pxzwj883fdlmlh37w71-nixos-24.11/nixos/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'newPlugins' of derivation 'idea-community-with-plugins-2024.1.3'
         at /nix/store/7l0qs803mn9m9pxzwj883fdlmlh37w71-nixos-24.11/nixos/pkgs/applications/editors/jetbrains/plugins/default.nix:91:7:
           90|       passthru.plugins = plugins ++ (ide.plugins or [ ]);
           91|       newPlugins = plugins;
             |       ^
           92|       disallowedReferences = [ ide ];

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

       … while evaluating derivation 'jetbrains-plugin-17718'
         whose name attribute is located at /nix/store/7l0qs803mn9m9pxzwj883fdlmlh37w71-nixos-24.11/nixos/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'src' of derivation 'jetbrains-plugin-17718'
         at /nix/store/7l0qs803mn9m9pxzwj883fdlmlh37w71-nixos-24.11/nixos/pkgs/applications/editors/jetbrains/plugins/default.nix:36:9:
           35|         '';
           36|         src = files."${file}";
             |         ^
           37|       } // specialPluginsInfo."${id}");

       … from call site
         at /nix/store/7l0qs803mn9m9pxzwj883fdlmlh37w71-nixos-24.11/nixos/pkgs/applications/editors/jetbrains/plugins/default.nix:53:42:
           52|         name = id;
           53|         value = ide: build: mkPlugin id (selectFile id ide build);
             |                                          ^
           54|       })

       … while calling 'selectFile'
         at /nix/store/7l0qs803mn9m9pxzwj883fdlmlh37w71-nixos-24.11/nixos/pkgs/applications/editors/jetbrains/plugins/default.nix:39:25:
           38|
           39|   selectFile = id: ide: build:
             |                         ^
           40|     if !builtins.elem ide pluginsJson.plugins."${id}".compatible then

       … while calling the 'throw' builtin
         at /nix/store/7l0qs803mn9m9pxzwj883fdlmlh37w71-nixos-24.11/nixos/pkgs/applications/editors/jetbrains/plugins/default.nix:43:7:
           42|     else if !pluginsJson.plugins."${id}".builds ? "${build}" then
           43|       throw "Jetbrains IDEs with build ${build} are not in nixpkgs. Try update_plugins.py with --with-build?"
             |       ^
           44|     else if pluginsJson.plugins."${id}".builds."${build}" == null then

       error: Jetbrains IDEs with build 241.17890.1 are not in nixpkgs. Try update_plugins.py with --with-build?
```
## Additional context

## Metadata

## Notify maintainers

@theCapypara @liff

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/366062
