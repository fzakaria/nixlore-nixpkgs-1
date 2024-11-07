From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] darwin: set the minimum version to macOS 11.3; nixos/doc/rl-2505: announce macOS version support policy
Date: Thu, 07 Nov 2024 12:16:29 +0000
Message-ID: <352129.c2462090393@nixpkgs.nixlore.dev>
In-Reply-To: <352129@nixpkgs.nixlore.dev>
References: <352129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352129#issuecomment-2462090393
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't run nixpkgs-review on x86_64-darwin; if that's expected ignore this dump:
```
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs staging:refs/nixpkgs-review/0 pull/352129/head:refs/nixpkgs-review/1
remote: Enumerating objects: 6554, done.
remote: Counting objects: 100% (4434/4434), done.
remote: Compressing objects: 100% (1027/1027), done.
remote: Total 6554 (delta 3801), reused 3822 (delta 3359), pack-reused 2120 (from 1)
Receiving objects: 100% (6554/6554), 5.81 MiB | 8.23 MiB/s, done.
Resolving deltas: 100% (4431/4431), completed with 1205 local objects.
From github.com:NixOS/nixpkgs
   ce92a3fe85c9..2f7285a72969  staging               -> refs/nixpkgs-review/0
 + 35d342567a48...f17e590355d6 refs/pull/352129/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs 2f7285a7296988838b6e106daca237fd084b4345
Preparing worktree (detached HEAD 2f7285a72969)
Updating files: 100% (44080/44080), done.
HEAD is now at 2f7285a72969 Merge staging-next into staging
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-darwin -f <nixpkgs> --nix-path nixpkgs=/Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs nixpkgs-overlays=/var/folders/wf/hvl_z7t95xq489pb07g9sxzc0000gn/T/tmpetxhova4 -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
error:
       … while evaluating the attribute 'blucontrol'
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/top-level/all-packages.nix:28080:3:
        28079|
        28080|   blucontrol = callPackage ../applications/misc/blucontrol/wrapper.nix {
             |   ^
        28081|     inherit (haskellPackages) ghcWithPackages;

       … while evaluating the 'name' attribute of a derivation

       … from call site
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:354:9:
          353|         in
          354|         lib.strings.sanitizeDerivationName (
             |         ^
          355|           if attrs ? name

       … while calling anonymous lambda
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/lib/strings.nix:2625:3:
         2624|   in
         2625|   string:
             |   ^
         2626|   # First detect the common case of already valid strings, to speed those up

       … while evaluating a branch condition
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/lib/strings.nix:2627:3:
         2626|   # First detect the common case of already valid strings, to speed those up
         2627|   if stringLength string <= 207 && okRegex string != null
             |   ^
         2628|   then unsafeDiscardStringContext string

       … in the left operand of the AND (&&) operator
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/lib/strings.nix:2627:33:
         2626|   # First detect the common case of already valid strings, to speed those up
         2627|   if stringLength string <= 207 && okRegex string != null
             |                                 ^
         2628|   then unsafeDiscardStringContext string

       … in the argument of the not operator
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/lib/strings.nix:2627:26:
         2626|   # First detect the common case of already valid strings, to speed those up
         2627|   if stringLength string <= 207 && okRegex string != null
             |                          ^
         2628|   then unsafeDiscardStringContext string

       … while calling the 'lessThan' builtin
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/lib/strings.nix:2627:26:
         2626|   # First detect the common case of already valid strings, to speed those up
         2627|   if stringLength string <= 207 && okRegex string != null
             |                          ^
         2628|   then unsafeDiscardStringContext string

       … while calling the 'stringLength' builtin
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/lib/strings.nix:2627:6:
         2626|   # First detect the common case of already valid strings, to speed those up
         2627|   if stringLength string <= 207 && okRegex string != null
             |      ^
         2628|   then unsafeDiscardStringContext string

       … in the condition of the assert statement
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:359:13:
          358|             # we cannot coerce null to a string below
          359|             assert assertMsg (attrs ? version && attrs.version != null) "The `version` attribute cannot be null.";
             |             ^
          360|             "${attrs.pname}${staticMarker}${hostSuffix}-${attrs.version}"

       … from call site
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:359:20:
          358|             # we cannot coerce null to a string below
          359|             assert assertMsg (attrs ? version && attrs.version != null) "The `version` attribute cannot be null.";
             |                    ^
          360|             "${attrs.pname}${staticMarker}${hostSuffix}-${attrs.version}"

       … while calling 'assertMsg'
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/lib/asserts.nix:41:5:
           40|     pred:
           41|     msg:
             |     ^
           42|     pred || builtins.throw msg;

       … in the left operand of the OR (||) operator
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/lib/asserts.nix:42:10:
           41|     msg:
           42|     pred || builtins.throw msg;
             |          ^
           43|

       … in the right operand of the AND (&&) operator
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:359:47:
          358|             # we cannot coerce null to a string below
          359|             assert assertMsg (attrs ? version && attrs.version != null) "The `version` attribute cannot be null.";
             |                                               ^
          360|             "${attrs.pname}${staticMarker}${hostSuffix}-${attrs.version}"

       … while evaluating the attribute 'version'
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/applications/misc/blucontrol/wrapper.nix:7:5:
            6|     pname = "blucontrol-with-packages";
            7|     version = blucontrolEnv.version;
             |     ^
            8|

       … while calling a functor (an attribute set with a '__functor' attribute)
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/applications/misc/blucontrol/wrapper.nix:3:19:
            2| let
            3|   blucontrolEnv = ghcWithPackages (self: [ self.blucontrol ] ++ packages self);
             |                   ^
            4| in

       … from call site
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/development/haskell-modules/make-package-set.nix:94:56:
           93|       # Converts a returned function to a functor attribute set if necessary
           94|       ensureAttrs = v: if builtins.isFunction v then { __functor = _: v; } else v;
             |                                                        ^
           95|

       … while calling anonymous lambda
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/development/haskell-modules/with-packages-wrapper.nix:19:1:
           18| #   (hpkgs: [ hpkgs.mtl hpkgs.lens ])
           19| selectPackages:
             | ^
           20|

       … while evaluating a branch condition
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/development/haskell-modules/with-packages-wrapper.nix:79:1:
           78|
           79| if paths == [] && !useLLVM then ghc else
             | ^
           80| symlinkJoin {

       … in the left operand of the AND (&&) operator
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/development/haskell-modules/with-packages-wrapper.nix:79:16:
           78|
           79| if paths == [] && !useLLVM then ghc else
             |                ^
           80| symlinkJoin {

       … while calling the 'concatLists' builtin
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/development/haskell-modules/with-packages-wrapper.nix:64:19:
           63|   packageCfgDir = "${libDir}/package.conf.d";
           64|   paths         = lib.concatLists (
             |                   ^
           65|                     builtins.map

       … while calling the 'map' builtin
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/development/haskell-modules/with-packages-wrapper.nix:65:21:
           64|   paths         = lib.concatLists (
           65|                     builtins.map
             |                     ^
           66|                       (pkg: [ pkg ] ++ lib.optionals installDocumentation [ (lib.getOutput "doc" pkg) ])

       … while calling the 'filter' builtin
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/development/haskell-modules/with-packages-wrapper.nix:67:24:
           66|                       (pkg: [ pkg ] ++ lib.optionals installDocumentation [ (lib.getOutput "doc" pkg) ])
           67|                       (lib.filter (x: x ? isHaskellLibrary) (lib.closePropagation packages))
             |                        ^
           68|                   );

       … from call site
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/development/haskell-modules/with-packages-wrapper.nix:67:62:
           66|                       (pkg: [ pkg ] ++ lib.optionals installDocumentation [ (lib.getOutput "doc" pkg) ])
           67|                       (lib.filter (x: x ? isHaskellLibrary) (lib.closePropagation packages))
             |                                                              ^
           68|                   );

       … while calling 'closePropagationFast'
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/lib/deprecated/misc.nix:192:26:
          191|   # See https://github.com/NixOS/nixpkgs/pull/194391 for details.
          192|   closePropagationFast = list:
             |                          ^
          193|     builtins.map (x: x.val) (builtins.genericClosure {

       … while calling the 'map' builtin
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/lib/deprecated/misc.nix:193:5:
          192|   closePropagationFast = list:
          193|     builtins.map (x: x.val) (builtins.genericClosure {
             |     ^
          194|       startSet = builtins.map (x: {

       … while calling the 'genericClosure' builtin
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/lib/deprecated/misc.nix:193:30:
          192|   closePropagationFast = list:
          193|     builtins.map (x: x.val) (builtins.genericClosure {
             |                              ^
          194|       startSet = builtins.map (x: {

       … while evaluating the attribute 'outPath'
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/lib/customisation.nix:366:7:
          365|       drvPath = assert condition; drv.drvPath;
          366|       outPath = assert condition; drv.outPath;
             |       ^
          367|     };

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

       … while evaluating derivation 'blucontrol-0.7.1.0'
         whose name attribute is located at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'buildInputs' of derivation 'blucontrol-0.7.1.0'
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:383:7:
          382|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          383|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          384|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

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

       … while evaluating derivation 'libX11-1.8.10'
         whose name attribute is located at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'buildInputs' of derivation 'libX11-1.8.10'
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:383:7:
          382|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          383|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          384|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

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

       … while evaluating derivation 'xorgproto-2024.1'
         whose name attribute is located at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute '__impureHostDeps' of derivation 'xorgproto-2024.1'
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:451:7:
          450|       __propagatedSandboxProfile = unique (computedPropagatedSandboxProfile ++ [ propagatedSandboxProfile ]);
          451|       __impureHostDeps = computedImpureHostDeps ++ computedPropagatedImpureHostDeps ++ __propagatedImpureHostDeps ++ __impureHostDeps ++ stdenv.__extraImpureHostDeps ++ [
             |       ^
          452|         "/dev/zero"

       … while calling the 'foldl'' builtin
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:435:11:
          434|         computedImpureHostDeps =
          435|           unique (concatMap (input: input.__propagatedImpureHostDeps or [])
             |           ^
          436|             (stdenv.extraNativeBuildInputs

       … while calling the 'concatMap' builtin
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:435:19:
          434|         computedImpureHostDeps =
          435|           unique (concatMap (input: input.__propagatedImpureHostDeps or [])
             |                   ^
          436|             (stdenv.extraNativeBuildInputs

       … while calling anonymous lambda
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:435:30:
          434|         computedImpureHostDeps =
          435|           unique (concatMap (input: input.__propagatedImpureHostDeps or [])
             |                              ^
          436|             (stdenv.extraNativeBuildInputs

       … while evaluating the attribute '__propagatedImpureHostDeps'
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:457:7:
          456|       ];
          457|       __propagatedImpureHostDeps = computedPropagatedImpureHostDeps ++ __propagatedImpureHostDeps;
             |       ^
          458|     }) //

       … while calling the 'foldl'' builtin
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:441:11:
          440|         computedPropagatedImpureHostDeps =
          441|           unique (concatMap (input: input.__propagatedImpureHostDeps or [])
             |           ^
          442|             allPropagatedDependencies);

       … while calling the 'concatMap' builtin
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:441:19:
          440|         computedPropagatedImpureHostDeps =
          441|           unique (concatMap (input: input.__propagatedImpureHostDeps or [])
             |                   ^
          442|             allPropagatedDependencies);

       … while calling anonymous lambda
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:441:30:
          440|         computedPropagatedImpureHostDeps =
          441|           unique (concatMap (input: input.__propagatedImpureHostDeps or [])
             |                              ^
          442|             allPropagatedDependencies);

       … from call site
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:441:37:
          440|         computedPropagatedImpureHostDeps =
          441|           unique (concatMap (input: input.__propagatedImpureHostDeps or [])
             |                                     ^
          442|             allPropagatedDependencies);

       … while calling anonymous lambda
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:326:13:
          325|       (map (drv: getDev drv.__spliced.hostHost or drv) (checkDependencyList "depsHostHostPropagated" depsHostHostPropagated))
          326|       (map (drv: getDev drv.__spliced.hostTarget or drv) (checkDependencyList "propagatedBuildInputs" propagatedBuildInputs))
             |             ^
          327|     ]

       … from call site
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:326:18:
          325|       (map (drv: getDev drv.__spliced.hostHost or drv) (checkDependencyList "depsHostHostPropagated" depsHostHostPropagated))
          326|       (map (drv: getDev drv.__spliced.hostTarget or drv) (checkDependencyList "propagatedBuildInputs" propagatedBuildInputs))
             |                  ^
          327|     ]

       … while calling 'getOutput'
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/lib/attrsets.nix:1796:23:
         1795|   */
         1796|   getOutput = output: pkg:
             |                       ^
         1797|     if ! pkg ? outputSpecified || ! pkg.outputSpecified

       … while evaluating a branch condition
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/lib/attrsets.nix:1797:5:
         1796|   getOutput = output: pkg:
         1797|     if ! pkg ? outputSpecified || ! pkg.outputSpecified
             |     ^
         1798|       then pkg.${output} or pkg.out or pkg

       … in the left operand of the OR (||) operator
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/lib/attrsets.nix:1797:32:
         1796|   getOutput = output: pkg:
         1797|     if ! pkg ? outputSpecified || ! pkg.outputSpecified
             |                                ^
         1798|       then pkg.${output} or pkg.out or pkg

       … in the argument of the not operator
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/lib/attrsets.nix:1797:10:
         1796|   getOutput = output: pkg:
         1797|     if ! pkg ? outputSpecified || ! pkg.outputSpecified
             |          ^
         1798|       then pkg.${output} or pkg.out or pkg

       … from call site
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:326:25:
          325|       (map (drv: getDev drv.__spliced.hostHost or drv) (checkDependencyList "depsHostHostPropagated" depsHostHostPropagated))
          326|       (map (drv: getDev drv.__spliced.hostTarget or drv) (checkDependencyList "propagatedBuildInputs" propagatedBuildInputs))
             |                         ^
          327|     ]

       … while calling anonymous lambda
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/lib/lists.nix:334:29:
          333|   */
          334|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                             ^
          335|

       … from call site
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/lib/lists.nix:334:32:
          333|   */
          334|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                                ^
          335|

       … while calling anonymous lambda
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:281:15:
          280|     imap1
          281|       (index: dep:
             |               ^
          282|         if isDerivation dep || dep == null || builtins.isString dep || builtins.isPath dep then dep

       … while evaluating a branch condition
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:282:9:
          281|       (index: dep:
          282|         if isDerivation dep || dep == null || builtins.isString dep || builtins.isPath dep then dep
             |         ^
          283|         else if isList dep then checkDependencyList' ([index] ++ positions) name dep

       … in the left operand of the OR (||) operator
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:282:69:
          281|       (index: dep:
          282|         if isDerivation dep || dep == null || builtins.isString dep || builtins.isPath dep then dep
             |                                                                     ^
          283|         else if isList dep then checkDependencyList' ([index] ++ positions) name dep

       … in the left operand of the OR (||) operator
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:282:44:
          281|       (index: dep:
          282|         if isDerivation dep || dep == null || builtins.isString dep || builtins.isPath dep then dep
             |                                            ^
          283|         else if isList dep then checkDependencyList' ([index] ++ positions) name dep

       … in the left operand of the OR (||) operator
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:282:29:
          281|       (index: dep:
          282|         if isDerivation dep || dep == null || builtins.isString dep || builtins.isPath dep then dep
             |                             ^
          283|         else if isList dep then checkDependencyList' ([index] ++ positions) name dep

       … from call site
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:282:12:
          281|       (index: dep:
          282|         if isDerivation dep || dep == null || builtins.isString dep || builtins.isPath dep then dep
             |            ^
          283|         else if isList dep then checkDependencyList' ([index] ++ positions) name dep

       … while calling 'isDerivation'
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/lib/attrsets.nix:1282:5:
         1281|   isDerivation =
         1282|     value: value.type or null == "derivation";
             |     ^
         1283|

       … while calling the 'elemAt' builtin
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/lib/lists.nix:334:43:
          333|   */
          334|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                                           ^
          335|

       … while calling 'checkDrv'
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:206:26:
          205|
          206|     checkDrv = attrName: drv:
             |                          ^
          207|       if (isPythonModule drv) && (isMismatchedPython drv) then throwMismatch attrName drv

       … while evaluating a branch condition
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:207:7:
          206|     checkDrv = attrName: drv:
          207|       if (isPythonModule drv) && (isMismatchedPython drv) then throwMismatch attrName drv
             |       ^
          208|       else drv;

       … in the right operand of the AND (&&) operator
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:207:31:
          206|     checkDrv = attrName: drv:
          207|       if (isPythonModule drv) && (isMismatchedPython drv) then throwMismatch attrName drv
             |                               ^
          208|       else drv;

       … from call site
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:207:35:
          206|     checkDrv = attrName: drv:
          207|       if (isPythonModule drv) && (isMismatchedPython drv) then throwMismatch attrName drv
             |                                   ^
          208|       else drv;

       … while calling 'isMismatchedPython'
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:48:24:
           47|
           48|   isMismatchedPython = drv: drv.pythonModule != python;
             |                        ^
           49|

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

       … while evaluating derivation 'python3-3.12.7'
         whose name attribute is located at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'CPPFLAGS' of derivation 'python3-3.12.7'

       … while calling anonymous lambda
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:584:11:
          583|     mapAttrs
          584|       (n: v: assert assertMsg (isString v || isBool v || isInt v || isDerivation v)
             |           ^
          585|         "The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `${n}` attribute is of type ${builtins.typeOf v}."; v)

       … in the condition of the assert statement
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:584:14:
          583|     mapAttrs
          584|       (n: v: assert assertMsg (isString v || isBool v || isInt v || isDerivation v)
             |              ^
          585|         "The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `${n}` attribute is of type ${builtins.typeOf v}."; v)

       … from call site
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:584:21:
          583|     mapAttrs
          584|       (n: v: assert assertMsg (isString v || isBool v || isInt v || isDerivation v)
             |                     ^
          585|         "The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `${n}` attribute is of type ${builtins.typeOf v}."; v)

       … while calling 'assertMsg'
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/lib/asserts.nix:41:5:
           40|     pred:
           41|     msg:
             |     ^
           42|     pred || builtins.throw msg;

       … in the left operand of the OR (||) operator
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/lib/asserts.nix:42:10:
           41|     msg:
           42|     pred || builtins.throw msg;
             |          ^
           43|

       … in the left operand of the OR (||) operator
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:584:66:
          583|     mapAttrs
          584|       (n: v: assert assertMsg (isString v || isBool v || isInt v || isDerivation v)
             |                                                                  ^
          585|         "The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `${n}` attribute is of type ${builtins.typeOf v}."; v)

       … in the left operand of the OR (||) operator
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:584:55:
          583|     mapAttrs
          584|       (n: v: assert assertMsg (isString v || isBool v || isInt v || isDerivation v)
             |                                                       ^
          585|         "The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `${n}` attribute is of type ${builtins.typeOf v}."; v)

       … in the left operand of the OR (||) operator
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:584:43:
          583|     mapAttrs
          584|       (n: v: assert assertMsg (isString v || isBool v || isInt v || isDerivation v)
             |                                           ^
          585|         "The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `${n}` attribute is of type ${builtins.typeOf v}."; v)

       … while calling the 'isString' builtin
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:584:32:
          583|     mapAttrs
          584|       (n: v: assert assertMsg (isString v || isBool v || isInt v || isDerivation v)
             |                                ^
          585|         "The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `${n}` attribute is of type ${builtins.typeOf v}."; v)

       … while calling the 'concatStringsSep' builtin
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/development/interpreters/python/cpython/default.nix:329:16:
          328|   env = {
          329|     CPPFLAGS = concatStringsSep " " (map (p: "-I${getDev p}/include") buildInputs);
             |                ^
          330|     LDFLAGS = concatStringsSep " " (map (p: "-L${getLib p}/lib") buildInputs);

       … while calling anonymous lambda
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/development/interpreters/python/cpython/default.nix:329:43:
          328|   env = {
          329|     CPPFLAGS = concatStringsSep " " (map (p: "-I${getDev p}/include") buildInputs);
             |                                           ^
          330|     LDFLAGS = concatStringsSep " " (map (p: "-L${getLib p}/lib") buildInputs);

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

       … while evaluating derivation 'apple-sdk-11.3'
         whose name attribute is located at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'propagatedBuildInputs' of derivation 'apple-sdk-11.3'
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:390:7:
          389|       depsHostHostPropagated      = elemAt (elemAt propagatedDependencies 1) 0;
          390|       propagatedBuildInputs       = elemAt (elemAt propagatedDependencies 1) 1;
             |       ^
          391|       depsTargetTargetPropagated  = elemAt (elemAt propagatedDependencies 2) 0;

       … while evaluating list element at index 3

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

       … while evaluating derivation 'libutil-72'
         whose name attribute is located at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute '__impureHostDeps' of derivation 'libutil-72'
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:451:7:
          450|       __propagatedSandboxProfile = unique (computedPropagatedSandboxProfile ++ [ propagatedSandboxProfile ]);
          451|       __impureHostDeps = computedImpureHostDeps ++ computedPropagatedImpureHostDeps ++ __propagatedImpureHostDeps ++ __impureHostDeps ++ stdenv.__extraImpureHostDeps ++ [
             |       ^
          452|         "/dev/zero"

       … while calling the 'foldl'' builtin
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:435:11:
          434|         computedImpureHostDeps =
          435|           unique (concatMap (input: input.__propagatedImpureHostDeps or [])
             |           ^
          436|             (stdenv.extraNativeBuildInputs

       … while calling the 'concatMap' builtin
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:435:19:
          434|         computedImpureHostDeps =
          435|           unique (concatMap (input: input.__propagatedImpureHostDeps or [])
             |                   ^
          436|             (stdenv.extraNativeBuildInputs

       … while calling anonymous lambda
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:435:30:
          434|         computedImpureHostDeps =
          435|           unique (concatMap (input: input.__propagatedImpureHostDeps or [])
             |                              ^
          436|             (stdenv.extraNativeBuildInputs

       … while evaluating the attribute '__propagatedImpureHostDeps'
         at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:457:7:
          456|       ];
          457|       __propagatedImpureHostDeps = computedPropagatedImpureHostDeps ++ __propagatedImpureHostDeps;
             |       ^
          458|     }) //

       error: infinite recursion encountered
       at /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:457:7:
          456|       ];
          457|       __propagatedImpureHostDeps = computedPropagatedImpureHostDeps ++ __propagatedImpureHostDeps;
             |       ^
          458|     }) //
https://github.com/NixOS/nixpkgs/pull/352129 failed to build: Failed to list packages: nix-env failed with exit code 1
$ git worktree remove -f /Users/sirio/.cache/nixpkgs-review/pr-352129/nixpkgs

Error: exit status 1
```
