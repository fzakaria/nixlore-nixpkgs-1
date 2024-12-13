From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix-rebuild fail: error: attribute 'man' missing
Date: Fri, 13 Dec 2024 19:55:26 +0000
Message-ID: <365004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365004
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. sudo nixos-rebuild switch --upgrade (I'm on 24.11)

## Build log

Build Log
```
$ sudo nixos-rebuild switch --upgrade --show-trace
unpacking 3 channels...
building Nix...
building the system configuration...
error:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/default.nix:1:273:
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
         at /nix/store/3nna4a37vlq67d8fqbp8khsh049kyw42-nixos-24.11/nixos/pkgs/stdenv/generic/make-derivation.nix:64:5:
           63|   mkDerivation =
           64|     fnOrAttrs:
             |     ^
           65|       if builtins.isFunction fnOrAttrs

       … while evaluating a branch condition
         at /nix/store/3nna4a37vlq67d8fqbp8khsh049kyw42-nixos-24.11/nixos/pkgs/stdenv/generic/make-derivation.nix:65:7:
           64|     fnOrAttrs:
           65|       if builtins.isFunction fnOrAttrs
             |       ^
           66|       then makeDerivationExtensible fnOrAttrs

       … while calling the 'isFunction' builtin
         at /nix/store/3nna4a37vlq67d8fqbp8khsh049kyw42-nixos-24.11/nixos/pkgs/stdenv/generic/make-derivation.nix:65:10:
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
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activation-script.nix:1:4216:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activation-script.nix:1:4225:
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
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc-activation.nix:1:175:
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
         whose name attribute is located at /nix/store/3nna4a37vlq67d8fqbp8khsh049kyw42-nixos-24.11/nixos/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'buildCommand' of derivation 'etc'
         at /nix/store/3nna4a37vlq67d8fqbp8khsh049kyw42-nixos-24.11/nixos/pkgs/build-support/trivial-builders/default.nix:59:17:
           58|         enableParallelBuilding = true;
           59|         inherit buildCommand name;
             |                 ^
           60|         passAsFile = [ "buildCommand" ]

       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc.nix:1:1306:
       … while calling 'concatMapStringsSep'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings.nix:1:3621:
       … while calling the 'concatStringsSep' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings.nix:1:3627:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc.nix:1:1336:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc.nix:1:1346:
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
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc.nix:1:1456:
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
         whose name attribute is located at /nix/store/3nna4a37vlq67d8fqbp8khsh049kyw42-nixos-24.11/nixos/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'serviceDirectories' of derivation 'dbus-1'
         at /nix/store/3nna4a37vlq67d8fqbp8khsh049kyw42-nixos-24.11/nixos/pkgs/development/libraries/dbus/make-dbus-conf.nix:17:13:
           16|   {
           17|     inherit serviceDirectories suidHelper apparmor;
             |             ^
           18|     preferLocalBuild = true;

       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:1:18520:
       … while evaluating the attribute 'value'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:35651:
       (10 duplicate frames omitted)

       … while evaluating derivation 'system-path'
         whose name attribute is located at /nix/store/3nna4a37vlq67d8fqbp8khsh049kyw42-nixos-24.11/nixos/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'passAsFile' of derivation 'system-path'
         at /nix/store/3nna4a37vlq67d8fqbp8khsh049kyw42-nixos-24.11/nixos/pkgs/build-support/trivial-builders/default.nix:60:9:
           59|         inherit buildCommand name;
           60|         passAsFile = [ "buildCommand" ]
             |         ^
           61|           ++ (derivationArgs.passAsFile or [ ]);

       … while evaluating the attribute 'passAsFile'
         at /nix/store/3nna4a37vlq67d8fqbp8khsh049kyw42-nixos-24.11/nixos/pkgs/build-support/buildenv/default.nix:87:5:
           86|     # XXX: The size is somewhat arbitrary
           87|     passAsFile = if builtins.stringLength pkgs >= 128*1024 then [ "pkgs" ] else [ ];
             |     ^
           88|   }

       … while evaluating a branch condition
         at /nix/store/3nna4a37vlq67d8fqbp8khsh049kyw42-nixos-24.11/nixos/pkgs/build-support/buildenv/default.nix:87:18:
           86|     # XXX: The size is somewhat arbitrary
           87|     passAsFile = if builtins.stringLength pkgs >= 128*1024 then [ "pkgs" ] else [ ];
             |                  ^
           88|   }

       … in the argument of the not operator
         at /nix/store/3nna4a37vlq67d8fqbp8khsh049kyw42-nixos-24.11/nixos/pkgs/build-support/buildenv/default.nix:87:48:
           86|     # XXX: The size is somewhat arbitrary
           87|     passAsFile = if builtins.stringLength pkgs >= 128*1024 then [ "pkgs" ] else [ ];
             |                                                ^
           88|   }

       … while calling the 'lessThan' builtin
         at /nix/store/3nna4a37vlq67d8fqbp8khsh049kyw42-nixos-24.11/nixos/pkgs/build-support/buildenv/default.nix:87:48:
           86|     # XXX: The size is somewhat arbitrary
           87|     passAsFile = if builtins.stringLength pkgs >= 128*1024 then [ "pkgs" ] else [ ];
             |                                                ^
           88|   }

       … while calling the 'stringLength' builtin
         at /nix/store/3nna4a37vlq67d8fqbp8khsh049kyw42-nixos-24.11/nixos/pkgs/build-support/buildenv/default.nix:87:21:
           86|     # XXX: The size is somewhat arbitrary
           87|     passAsFile = if builtins.stringLength pkgs >= 128*1024 then [ "pkgs" ] else [ ];
             |                     ^
           88|   }

       … while calling the 'toJSON' builtin
         at /nix/store/3nna4a37vlq67d8fqbp8khsh049kyw42-nixos-24.11/nixos/pkgs/build-support/buildenv/default.nix:82:12:
           81|             nativeBuildInputs buildInputs;
           82|     pkgs = builtins.toJSON chosenOutputs;
             |            ^
           83|     extraPathsFrom = lib.optional includeClosures (writeClosure pathsForClosure);

       … while evaluating list element at index 14

       … while evaluating attribute 'paths'
         at /nix/store/3nna4a37vlq67d8fqbp8khsh049kyw42-nixos-24.11/nixos/pkgs/build-support/buildenv/default.nix:57:5:
           56|   chosenOutputs = map (drv: {
           57|     paths =
             |     ^
           58|       # First add the usual output(s): respect if user has chosen explicitly,

       … while evaluating list element at index 1
         at /nix/store/3nna4a37vlq67d8fqbp8khsh049kyw42-nixos-24.11/nixos/pkgs/build-support/buildenv/default.nix:57:5:
           56|   chosenOutputs = map (drv: {
           57|     paths =
             |     ^
           58|       # First add the usual output(s): respect if user has chosen explicitly,

       … from call site
         at /nix/store/3nna4a37vlq67d8fqbp8khsh049kyw42-nixos-24.11/nixos/pkgs/build-support/buildenv/default.nix:57:5:
           56|   chosenOutputs = map (drv: {
           57|     paths =
             |     ^
           58|       # First add the usual output(s): respect if user has chosen explicitly,

       … while calling anonymous lambda
         at /nix/store/3nna4a37vlq67d8fqbp8khsh049kyw42-nixos-24.11/nixos/pkgs/build-support/buildenv/default.nix:64:19:
           63|           && drv.meta.outputsToInstall or null != null
           64|         then map (outName: drv.${outName}) drv.meta.outputsToInstall
             |                   ^
           65|         else [ drv ])

       error: attribute 'man' missing
       at /nix/store/3nna4a37vlq67d8fqbp8khsh049kyw42-nixos-24.11/nixos/pkgs/build-support/buildenv/default.nix:64:28:
           63|           && drv.meta.outputsToInstall or null != null
           64|         then map (outName: drv.${outName}) drv.meta.outputsToInstall
             |                            ^
           65|         else [ drv ])
```
## Additional context

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.11, NixOS, 24.11 (Vicuna), 24.11.710650.e2605d0744c2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"home-manager, nixos-24.11, plasma-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365004
