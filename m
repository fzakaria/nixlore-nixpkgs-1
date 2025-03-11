From: "ljuzig" <ljuzig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] electron-{bin,source,chromedriver}_35: init at 35.0.3
Date: Tue, 11 Mar 2025 20:20:32 +0000
Message-ID: <387294.c2715616569@nixpkgs.nixlore.dev>
In-Reply-To: <387294@nixpkgs.nixlore.dev>
References: <387294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387294#issuecomment-2715616569
X-GitHub-Login: ljuzig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am looking at the `electron_33` sources now and it seems like `generate_config_gypi.py` is still there, seemingly the same. Maybe that code path just wasn't triggered yet.
>
> Perhaps this means that we can unconditionally use an int instead of a string, since the logic didn't change. Might be worth checking out.

I built `electron_33` a few days ago without needing to force that value to an int. I can try building it again with `node_module_version = lib.toInt info.modules;` to check if that triggers any error.

> How can this possibly be an eval error? Could you run with `--show-trace`
```
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'nixos-system-nixos-24.11.715519.ebe2788eafd5'
         whose name attribute is located at /nix/store/zjwa5665x3izws6abpr4j9cdg4a5q9x6-nixos-24.11/nixos/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'buildCommand' of derivation 'nixos-system-nixos-24.11.715519.ebe2788eafd5'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix:1:2272:
       … from call site
         at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix:1:1283:
       … while calling anonymous lambda
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:27631:
         
        [...]

       … while evaluating attribute 'passAsFile' of derivation 'system-path'
         at /nix/store/zjwa5665x3izws6abpr4j9cdg4a5q9x6-nixos-24.11/nixos/pkgs/build-support/trivial-builders/default.nix:60:9:
           59|         inherit buildCommand name;
           60|         passAsFile = [ "buildCommand" ]
             |         ^
           61|           ++ (derivationArgs.passAsFile or [ ]);

       … while evaluating the attribute 'passAsFile'
         at /nix/store/zjwa5665x3izws6abpr4j9cdg4a5q9x6-nixos-24.11/nixos/pkgs/build-support/buildenv/default.nix:107:7:
          106|       # XXX: The size is somewhat arbitrary
          107|       passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |       ^
          108|     }

       … while evaluating a branch condition
         at /nix/store/zjwa5665x3izws6abpr4j9cdg4a5q9x6-nixos-24.11/nixos/pkgs/build-support/buildenv/default.nix:107:20:
          106|       # XXX: The size is somewhat arbitrary
          107|       passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                    ^
          108|     }

       … in the argument of the not operator
         at /nix/store/zjwa5665x3izws6abpr4j9cdg4a5q9x6-nixos-24.11/nixos/pkgs/build-support/buildenv/default.nix:107:50:
          106|       # XXX: The size is somewhat arbitrary
          107|       passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                                                  ^
          108|     }

       … while calling the 'lessThan' builtin
         at /nix/store/zjwa5665x3izws6abpr4j9cdg4a5q9x6-nixos-24.11/nixos/pkgs/build-support/buildenv/default.nix:107:50:
          106|       # XXX: The size is somewhat arbitrary
          107|       passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                                                  ^
          108|     }

       … while calling the 'stringLength' builtin
         at /nix/store/zjwa5665x3izws6abpr4j9cdg4a5q9x6-nixos-24.11/nixos/pkgs/build-support/buildenv/default.nix:107:23:
          106|       # XXX: The size is somewhat arbitrary
          107|       passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
             |                       ^
          108|     }

       … while calling the 'toJSON' builtin
         at /nix/store/zjwa5665x3izws6abpr4j9cdg4a5q9x6-nixos-24.11/nixos/pkgs/build-support/buildenv/default.nix:102:14:
          101|         ;
          102|       pkgs = builtins.toJSON chosenOutputs;
             |              ^
          103|       extraPathsFrom = lib.optional includeClosures (writeClosure pathsForClosure);

       … while evaluating list element at index 309

       … while evaluating attribute 'paths'
         at /nix/store/zjwa5665x3izws6abpr4j9cdg4a5q9x6-nixos-24.11/nixos/pkgs/build-support/buildenv/default.nix:64:7:
           63|     chosenOutputs = map (drv: {
           64|       paths =
             |       ^
           65|         # First add the usual output(s): respect if user has chosen explicitly,

       … while evaluating list element at index 0
         at /nix/store/zjwa5665x3izws6abpr4j9cdg4a5q9x6-nixos-24.11/nixos/pkgs/build-support/buildenv/default.nix:64:7:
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

       … while evaluating derivation 'electron-35.0.1'
         whose name attribute is located at /home/lju/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:375:7

       … while evaluating attribute 'buildCommand' of derivation 'electron-35.0.1'
         at /home/lju/nixpkgs/pkgs/development/tools/electron/wrapper.nix:29:3:
           28|
           29|   buildCommand = ''
             |   ^
           30|     gappsWrapperArgsHook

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

       … while evaluating derivation 'electron-unwrapped-35.0.1'
         whose name attribute is located at /home/lju/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:375:7

       … while evaluating attribute 'configurePhase' of derivation 'electron-unwrapped-35.0.1'
         at /home/lju/nixpkgs/pkgs/applications/networking/browsers/chromium/common.nix:788:5:
          787|
          788|     configurePhase = ''
             |     ^
          789|       runHook preConfigure

       … from call site
         at /home/lju/nixpkgs/pkgs/applications/networking/browsers/chromium/common.nix:794:23:
          793|       ${python3.pythonOnBuildForHost}/bin/python3 build/linux/unbundle/replace_gn_files.py --system-libraries ${toString gnSystemLibraries}
          794|       gn gen --args=${lib.escapeShellArg gnFlags} out/Release | tee gn-gen-outputs.txt
             |                       ^
          795|

       … while calling 'escapeShellArg'
         at /home/lju/nixpkgs/lib/strings.nix:1093:20:
         1092|   */
         1093|   escapeShellArg = arg:
             |                    ^
         1094|     let

       … while evaluating a branch condition
         at /home/lju/nixpkgs/lib/strings.nix:1097:7:
         1096|     in
         1097|       if match "[[:alnum:],._+:@%/-]+" string == null
             |       ^
         1098|       then "'${replaceStrings ["'"] ["'\\''"] string}'"

       … while calling the 'match' builtin
         at /home/lju/nixpkgs/lib/strings.nix:1097:10:
         1096|     in
         1097|       if match "[[:alnum:],._+:@%/-]+" string == null
             |          ^
         1098|       then "'${replaceStrings ["'"] ["'\\''"] string}'"

       … while evaluating the second argument passed to builtins.match

       … while calling the 'toString' builtin
         at /home/lju/nixpkgs/lib/strings.nix:1095:16:
         1094|     let
         1095|       string = toString arg;
             |                ^
         1096|     in

       … from call site
         at /home/lju/nixpkgs/pkgs/applications/networking/browsers/chromium/common.nix:654:15:
          653|
          654|     gnFlags = mkGnFlags (
             |               ^
          655|       {

       … while calling anonymous lambda
         at /home/lju/nixpkgs/pkgs/applications/networking/browsers/chromium/common.nix:151:5:
          150|     in
          151|     attrs: lib.concatStringsSep " " (lib.attrValues (lib.mapAttrs toFlag attrs));
             |     ^
          152|

       … while calling the 'concatStringsSep' builtin
         at /home/lju/nixpkgs/pkgs/applications/networking/browsers/chromium/common.nix:151:12:
          150|     in
          151|     attrs: lib.concatStringsSep " " (lib.attrValues (lib.mapAttrs toFlag attrs));
             |            ^
          152|

       … while calling 'toFlag'
         at /home/lju/nixpkgs/pkgs/applications/networking/browsers/chromium/common.nix:149:21:
          148|           throw "Unsupported type for GN value `${value}'.";
          149|       toFlag = key: value: "${key}=${sanitize value}";
             |                     ^
          150|     in

       … from call site
         at /home/lju/nixpkgs/pkgs/applications/networking/browsers/chromium/common.nix:149:38:
          148|           throw "Unsupported type for GN value `${value}'.";
          149|       toFlag = key: value: "${key}=${sanitize value}";
             |                                      ^
          150|     in

       … while calling 'sanitize'
         at /home/lju/nixpkgs/pkgs/applications/networking/browsers/chromium/common.nix:136:9:
          135|       sanitize =
          136|         value:
             |         ^
          137|         if value == true then

       … while evaluating a branch condition
         at /home/lju/nixpkgs/pkgs/applications/networking/browsers/chromium/common.nix:137:9:
          136|         value:
          137|         if value == true then
             |         ^
          138|           "true"

       … from call site
         at /home/lju/nixpkgs/pkgs/development/tools/electron/common.nix:188:27:
          187|     root_extra_deps = [ "//electron" ];
          188|     node_module_version = lib.toInt info.modules;
             |                           ^
          189|     v8_promise_internal_field_count = 1;

       … while calling anonymous lambda
         at /home/lju/nixpkgs/lib/strings.nix:2490:5:
         2489|     in
         2490|     str:
             |     ^
         2491|     let

       … while evaluating a branch condition
         at /home/lju/nixpkgs/lib/strings.nix:2506:7:
         2505|       # Error on presence of non digit characters.
         2506|       if strippedInput == null
             |       ^
         2507|       then throw generalError

       … while calling the 'match' builtin
         at /home/lju/nixpkgs/lib/strings.nix:2494:23:
         2493|       # and finally match any trailing whitespace.
         2494|       strippedInput = matchStripInput str;
             |                       ^
         2495|

       … while evaluating the second argument passed to builtins.match

       error: expected a string but found an integer: 133
```
