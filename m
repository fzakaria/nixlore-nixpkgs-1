From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.grpcio: fix src hash
Date: Mon, 28 Oct 2024 09:39:22 +0000
Message-ID: <351693.rc1818718984@nixpkgs.nixlore.dev>
In-Reply-To: <351693.patch.8fbfbf557a7a@nixpkgs.nixlore.dev>
References: <351693@nixpkgs.nixlore.dev> <351693.patch.8fbfbf557a7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351693#discussion_r1818718984
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grpcio/default.nix b/pkgs/development/python-modules/grpcio/default.nix
> @@ -5,7 +5,6 @@
>    c-ares,
>    cython,
>    fetchPypi,
> -  grpc,

somehow this seems to have broken evaluation.
```
error:
       … while evaluating the attribute 'drvPath'
         at /home/anna/src/nixpkgs.3/lib/customisation.nix:365:7:
          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |       ^
          366|       outPath = assert condition; drv.outPath;

       … while evaluating the attribute 'drvPath'
         at /home/anna/src/nixpkgs.3/lib/customisation.nix:365:7:
          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |       ^
          366|       outPath = assert condition; drv.outPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'python3.11-tensorflow-2.13.0'
         whose name attribute is located at /home/anna/src/nixpkgs.3/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'propagatedBuildInputs' of derivation 'python3.11-tensorflow-2.13.0'
         at /home/anna/src/nixpkgs.3/pkgs/stdenv/generic/make-derivation.nix:390:7:
          389|       depsHostHostPropagated      = elemAt (elemAt propagatedDependencies 1) 0;
          390|       propagatedBuildInputs       = elemAt (elemAt propagatedDependencies 1) 1;
             |       ^
          391|       depsTargetTargetPropagated  = elemAt (elemAt propagatedDependencies 2) 0;

       … while calling anonymous lambda
         at /home/anna/src/nixpkgs.3/pkgs/stdenv/generic/make-derivation.nix:326:13:
          325|       (map (drv: getDev drv.__spliced.hostHost or drv) (checkDependencyList "depsHostHostPropagated" depsHostHostPropagated))
          326|       (map (drv: getDev drv.__spliced.hostTarget or drv) (checkDependencyList "propagatedBuildInputs" propagatedBuildInputs))
             |             ^
          327|     ]

       … from call site
         at /home/anna/src/nixpkgs.3/pkgs/stdenv/generic/make-derivation.nix:326:18:
          325|       (map (drv: getDev drv.__spliced.hostHost or drv) (checkDependencyList "depsHostHostPropagated" depsHostHostPropagated))
          326|       (map (drv: getDev drv.__spliced.hostTarget or drv) (checkDependencyList "propagatedBuildInputs" propagatedBuildInputs))
             |                  ^
          327|     ]

       … while calling 'getOutput'
         at /home/anna/src/nixpkgs.3/lib/attrsets.nix:1797:23:
         1796|   */
         1797|   getOutput = output: pkg:
             |                       ^
         1798|     if ! pkg ? outputSpecified || ! pkg.outputSpecified

       … while evaluating a branch condition
         at /home/anna/src/nixpkgs.3/lib/attrsets.nix:1798:5:
         1797|   getOutput = output: pkg:
         1798|     if ! pkg ? outputSpecified || ! pkg.outputSpecified
             |     ^
         1799|       then pkg.${output} or pkg.out or pkg

       … in the left operand of the OR (||) operator
         at /home/anna/src/nixpkgs.3/lib/attrsets.nix:1798:32:
         1797|   getOutput = output: pkg:
         1798|     if ! pkg ? outputSpecified || ! pkg.outputSpecified
             |                                ^
         1799|       then pkg.${output} or pkg.out or pkg

       … in the argument of the not operator
         at /home/anna/src/nixpkgs.3/lib/attrsets.nix:1798:10:
         1797|   getOutput = output: pkg:
         1798|     if ! pkg ? outputSpecified || ! pkg.outputSpecified
             |          ^
         1799|       then pkg.${output} or pkg.out or pkg

       … from call site
         at /home/anna/src/nixpkgs.3/pkgs/stdenv/generic/make-derivation.nix:326:25:
          325|       (map (drv: getDev drv.__spliced.hostHost or drv) (checkDependencyList "depsHostHostPropagated" depsHostHostPropagated))
          326|       (map (drv: getDev drv.__spliced.hostTarget or drv) (checkDependencyList "propagatedBuildInputs" propagatedBuildInputs))
             |                         ^
          327|     ]

       … while calling anonymous lambda
         at /home/anna/src/nixpkgs.3/lib/lists.nix:334:29:
          333|   */
          334|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                             ^
          335|

       … from call site
         at /home/anna/src/nixpkgs.3/lib/lists.nix:334:32:
          333|   */
          334|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                                ^
          335|

       … while calling anonymous lambda
         at /home/anna/src/nixpkgs.3/pkgs/stdenv/generic/make-derivation.nix:281:15:
          280|     imap1
          281|       (index: dep:
             |               ^
          282|         if isDerivation dep || dep == null || builtins.isString dep || builtins.isPath dep then dep

       … while evaluating a branch condition
         at /home/anna/src/nixpkgs.3/pkgs/stdenv/generic/make-derivation.nix:282:9:
          281|       (index: dep:
          282|         if isDerivation dep || dep == null || builtins.isString dep || builtins.isPath dep then dep
             |         ^
          283|         else if isList dep then checkDependencyList' ([index] ++ positions) name dep

       … in the left operand of the OR (||) operator
         at /home/anna/src/nixpkgs.3/pkgs/stdenv/generic/make-derivation.nix:282:69:
          281|       (index: dep:
          282|         if isDerivation dep || dep == null || builtins.isString dep || builtins.isPath dep then dep
             |                                                                     ^
          283|         else if isList dep then checkDependencyList' ([index] ++ positions) name dep

       … in the left operand of the OR (||) operator
         at /home/anna/src/nixpkgs.3/pkgs/stdenv/generic/make-derivation.nix:282:44:
          281|       (index: dep:
          282|         if isDerivation dep || dep == null || builtins.isString dep || builtins.isPath dep then dep
             |                                            ^
          283|         else if isList dep then checkDependencyList' ([index] ++ positions) name dep

       … in the left operand of the OR (||) operator
         at /home/anna/src/nixpkgs.3/pkgs/stdenv/generic/make-derivation.nix:282:29:
          281|       (index: dep:
          282|         if isDerivation dep || dep == null || builtins.isString dep || builtins.isPath dep then dep
             |                             ^
          283|         else if isList dep then checkDependencyList' ([index] ++ positions) name dep

       … from call site
         at /home/anna/src/nixpkgs.3/pkgs/stdenv/generic/make-derivation.nix:282:12:
          281|       (index: dep:
          282|         if isDerivation dep || dep == null || builtins.isString dep || builtins.isPath dep then dep
             |            ^
          283|         else if isList dep then checkDependencyList' ([index] ++ positions) name dep

       … while calling 'isDerivation'
         at /home/anna/src/nixpkgs.3/lib/attrsets.nix:1283:5:
         1282|   isDerivation =
         1283|     value: value.type or null == "derivation";
             |     ^
         1284|

       … while calling the 'elemAt' builtin
         at /home/anna/src/nixpkgs.3/lib/lists.nix:334:43:
          333|   */
          334|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                                           ^
          335|

       … while calling 'checkDrv'
         at /home/anna/src/nixpkgs.3/pkgs/development/interpreters/python/mk-python-derivation.nix:206:26:
          205|
          206|     checkDrv = attrName: drv:
             |                          ^
          207|       if (isPythonModule drv) && (isMismatchedPython drv) then throwMismatch attrName drv

       … while evaluating a branch condition
         at /home/anna/src/nixpkgs.3/pkgs/development/interpreters/python/mk-python-derivation.nix:207:7:
          206|     checkDrv = attrName: drv:
          207|       if (isPythonModule drv) && (isMismatchedPython drv) then throwMismatch attrName drv
             |       ^
          208|       else drv;

       … in the left operand of the AND (&&) operator
         at /home/anna/src/nixpkgs.3/pkgs/development/interpreters/python/mk-python-derivation.nix:207:31:
          206|     checkDrv = attrName: drv:
          207|       if (isPythonModule drv) && (isMismatchedPython drv) then throwMismatch attrName drv
             |                               ^
          208|       else drv;

       … from call site
         at /home/anna/src/nixpkgs.3/pkgs/development/interpreters/python/mk-python-derivation.nix:207:11:
          206|     checkDrv = attrName: drv:
          207|       if (isPythonModule drv) && (isMismatchedPython drv) then throwMismatch attrName drv
             |           ^
          208|       else drv;

       … while calling 'isPythonModule'
         at /home/anna/src/nixpkgs.3/pkgs/development/interpreters/python/mk-python-derivation.nix:42:20:
           41|
           42|   isPythonModule = drv:
             |                    ^
           43|     # all pythonModules have the pythonModule attribute

       … in the left operand of the AND (&&) operator
         at /home/anna/src/nixpkgs.3/pkgs/development/interpreters/python/mk-python-derivation.nix:46:5:
           45|     # Some pythonModules are turned in to a pythonApplication by setting the field to false
           46|     && (!isBool drv.pythonModule);
             |     ^
           47|

       … while evaluating the attribute 'grpcioTF'
         at /home/anna/src/nixpkgs.3/pkgs/top-level/python-packages.nix:15477:7:
        15476|       };
        15477|       grpcioTF = self.grpcio.override {
             |       ^
        15478|         protobuf = protobufTF;

       … while calling a functor (an attribute set with a '__functor' attribute)
         at /home/anna/src/nixpkgs.3/pkgs/top-level/python-packages.nix:15477:18:
        15476|       };
        15477|       grpcioTF = self.grpcio.override {
             |                  ^
        15478|         protobuf = protobufTF;

       … from call site
         at /home/anna/src/nixpkgs.3/lib/trivial.nix:966:7:
          965|     { # TODO: Should we add call-time "type" checking like built in?
          966|       __functor = self: f;
             |       ^
          967|       __functionArgs = args;

       … while calling anonymous lambda
         at /home/anna/src/nixpkgs.3/lib/customisation.nix:144:34:
          143|       # Re-call the function but with different arguments
          144|       overrideArgs = mirrorArgs (newArgs: makeOverridable f (overrideWith newArgs));
             |                                  ^
          145|       # Change the result of the function call by applying g to it

       … while calling a functor (an attribute set with a '__functor' attribute)
         at /home/anna/src/nixpkgs.3/lib/customisation.nix:144:43:
          143|       # Re-call the function but with different arguments
          144|       overrideArgs = mirrorArgs (newArgs: makeOverridable f (overrideWith newArgs));
             |                                           ^
          145|       # Change the result of the function call by applying g to it

       … from call site
         at /home/anna/src/nixpkgs.3/lib/trivial.nix:966:7:
          965|     { # TODO: Should we add call-time "type" checking like built in?
          966|       __functor = self: f;
             |       ^
          967|       __functionArgs = args;

       … while calling anonymous lambda
         at /home/anna/src/nixpkgs.3/lib/customisation.nix:136:17:
          135|     in
          136|     mirrorArgs (origArgs:
             |                 ^
          137|     let

       … while evaluating a branch condition
         at /home/anna/src/nixpkgs.3/lib/customisation.nix:148:7:
          147|     in
          148|       if isAttrs result then
             |       ^
          149|         result // {

       … while calling the 'isAttrs' builtin
         at /home/anna/src/nixpkgs.3/lib/customisation.nix:148:10:
          147|     in
          148|       if isAttrs result then
             |          ^
          149|         result // {

       … from call site
         at /home/anna/src/nixpkgs.3/lib/customisation.nix:138:16:
          137|     let
          138|       result = f origArgs;
             |                ^
          139|

       error: function 'anonymous lambda' called with unexpected argument 'grpc'
       at /home/anna/src/nixpkgs.3/pkgs/development/python-modules/grpcio/default.nix:1:1:
            1| {
             | ^
            2|   lib,
```
