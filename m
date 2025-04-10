From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: Update pinned Nixpkgs
Date: Thu, 10 Apr 2025 16:18:51 +0000
Message-ID: <397453.c2794415580@nixpkgs.nixlore.dev>
In-Reply-To: <397453@nixpkgs.nixlore.dev>
References: <397453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397453#issuecomment-2794415580
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke tests:
```
running 'nix-build' '--arg' 'pkgs' '(import ./ci/. {}).pkgs' './lib/tests/release.nix'
error:
       … while evaluating an expression to select 'drvPath' on it
         at «internal»:1:552:
       … while calling the 'derivationStrict' builtin
         at «internal»:1:208:
       … while evaluating derivation 'nixpkgs-lib-tests'
         whose name attribute is located at /nix/store/dz79hkzhfjqv80a8sp43ldndgsc8fan4-source/pkgs/stdenv/generic/make-derivation.nix:438:13

       … while evaluating attribute 'paths' of derivation 'nixpkgs-lib-tests'
         at /nix/store/dz79hkzhfjqv80a8sp43ldndgsc8fan4-source/pkgs/build-support/trivial-builders/default.nix:622:11:
          621|           inherit preferLocalBuild allowSubstitutes;
          622|           paths = mapPaths (path: "${path}${stripPrefix}") paths;
             |           ^
          623|           passAsFile = [ "paths" ];

       … while calling anonymous lambda
         at /nix/store/dz79hkzhfjqv80a8sp43ldndgsc8fan4-source/pkgs/build-support/trivial-builders/default.nix:604:11:
          603|         map (
          604|           path:
             |           ^
          605|           if path == null then

       … from call site
         at /nix/store/dz79hkzhfjqv80a8sp43ldndgsc8fan4-source/pkgs/build-support/trivial-builders/default.nix:610:13:
          609|           else
          610|             f path
             |             ^
          611|         ) paths;

       … while calling anonymous lambda
         at /nix/store/dz79hkzhfjqv80a8sp43ldndgsc8fan4-source/pkgs/build-support/trivial-builders/default.nix:622:29:
          621|           inherit preferLocalBuild allowSubstitutes;
          622|           paths = mapPaths (path: "${path}${stripPrefix}") paths;
             |                             ^
          623|           passAsFile = [ "paths" ];

       … while calling the 'getAttr' builtin
         at «internal»:1:500:
       … while calling the 'derivationStrict' builtin
         at «internal»:1:208:
       … while evaluating the derivation attribute 'name'
         at /nix/store/dz79hkzhfjqv80a8sp43ldndgsc8fan4-source/pkgs/stdenv/generic/make-derivation.nix:438:13:
          437|           // (optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          438|             name =
             |             ^
          439|               let

       … while evaluating the `name` attribute passed to builtins.derivationStrict

       … from call site
         at /nix/store/dz79hkzhfjqv80a8sp43ldndgsc8fan4-source/pkgs/stdenv/generic/make-derivation.nix:456:15:
          455|               in
          456|               lib.strings.sanitizeDerivationName (
             |               ^
          457|                 if attrs ? name then

       … while calling anonymous lambda
         at /nix/store/dz79hkzhfjqv80a8sp43ldndgsc8fan4-source/lib/strings.nix:2743:5:
         2742|     in
         2743|     string:
             |     ^
         2744|     # First detect the common case of already valid strings, to speed those up

       … while evaluating a branch condition
         at /nix/store/dz79hkzhfjqv80a8sp43ldndgsc8fan4-source/lib/strings.nix:2745:5:
         2744|     # First detect the common case of already valid strings, to speed those up
         2745|     if stringLength string <= 207 && okRegex string != null then
             |     ^
         2746|       unsafeDiscardStringContext string

       … in the left operand of the AND (&&) operator
         at /nix/store/dz79hkzhfjqv80a8sp43ldndgsc8fan4-source/lib/strings.nix:2745:35:
         2744|     # First detect the common case of already valid strings, to speed those up
         2745|     if stringLength string <= 207 && okRegex string != null then
             |                                   ^
         2746|       unsafeDiscardStringContext string

       … in the argument of the not operator
         at /nix/store/dz79hkzhfjqv80a8sp43ldndgsc8fan4-source/lib/strings.nix:2745:28:
         2744|     # First detect the common case of already valid strings, to speed those up
         2745|     if stringLength string <= 207 && okRegex string != null then
             |                            ^
         2746|       unsafeDiscardStringContext string

       … while calling the 'lessThan' builtin
         at /nix/store/dz79hkzhfjqv80a8sp43ldndgsc8fan4-source/lib/strings.nix:2745:28:
         2744|     # First detect the common case of already valid strings, to speed those up
         2745|     if stringLength string <= 207 && okRegex string != null then
             |                            ^
         2746|       unsafeDiscardStringContext string

       … while calling the 'stringLength' builtin
         at /nix/store/dz79hkzhfjqv80a8sp43ldndgsc8fan4-source/lib/strings.nix:2745:8:
         2744|     # First detect the common case of already valid strings, to speed those up
         2745|     if stringLength string <= 207 && okRegex string != null then
             |        ^
         2746|       unsafeDiscardStringContext string

       … while evaluating the attribute 'name'
         at /nix/store/dz79hkzhfjqv80a8sp43ldndgsc8fan4-source/pkgs/build-support/trivial-builders/default.nix:80:30:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                              ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … while evaluating an expression to select 'version' on it
         at /home/k900/gh/NixOS/nixpkgs/lib/tests/test-with-nix.nix:17:42:
           16|
           17| pkgs.runCommand "nixpkgs-lib-tests-nix-${nix.version}"
             |                                          ^
           18|   {

       … from call site
         at /home/k900/gh/NixOS/nixpkgs/lib/tests/release.nix:14:22:
           13|     nix
           14|     pkgs-nixVersions.latest
             |                      ^
           15|   ],

       … while calling anonymous lambda
         at /home/k900/gh/NixOS/nixpkgs/lib/tests/nix-for-tests.nix:16:9:
           15| builtins.mapAttrs (
           16|   attr: pkg:
             |         ^
           17|   if lib.versionAtLeast pkg.version "2.29pre" then

       … while calling a functor (an attribute set with a '__functor' attribute)
         at /home/k900/gh/NixOS/nixpkgs/lib/tests/nix-for-tests.nix:20:5:
           19|   else
           20|     pkg.override { withAWS = false; }
             |     ^
           21| ) pkgs.nixVersions

       … from call site
         at /nix/store/dz79hkzhfjqv80a8sp43ldndgsc8fan4-source/lib/trivial.nix:989:5:
          988|     # TODO: Should we add call-time "type" checking like built in?
          989|     __functor = self: f;
             |     ^
          990|     __functionArgs = args;

       … while calling anonymous lambda
         at /nix/store/dz79hkzhfjqv80a8sp43ldndgsc8fan4-source/lib/customisation.nix:169:36:
          168|         # Re-call the function but with different arguments
          169|         overrideArgs = mirrorArgs (newArgs: makeOverridable f (overrideWith newArgs));
             |                                    ^
          170|         # Change the result of the function call by applying g to it

       … while calling a functor (an attribute set with a '__functor' attribute)
         at /nix/store/dz79hkzhfjqv80a8sp43ldndgsc8fan4-source/lib/customisation.nix:169:45:
          168|         # Re-call the function but with different arguments
          169|         overrideArgs = mirrorArgs (newArgs: makeOverridable f (overrideWith newArgs));
             |                                             ^
          170|         # Change the result of the function call by applying g to it

       … from call site
         at /nix/store/dz79hkzhfjqv80a8sp43ldndgsc8fan4-source/lib/trivial.nix:989:5:
          988|     # TODO: Should we add call-time "type" checking like built in?
          989|     __functor = self: f;
             |     ^
          990|     __functionArgs = args;

       … while calling anonymous lambda
         at /nix/store/dz79hkzhfjqv80a8sp43ldndgsc8fan4-source/lib/customisation.nix:161:7:
          160|     mirrorArgs (
          161|       origArgs:
             |       ^
          162|       let

       … while evaluating a branch condition
         at /nix/store/dz79hkzhfjqv80a8sp43ldndgsc8fan4-source/lib/customisation.nix:173:7:
          172|       in
          173|       if isAttrs result then
             |       ^
          174|         result

       … while calling the 'isAttrs' builtin
         at /nix/store/dz79hkzhfjqv80a8sp43ldndgsc8fan4-source/lib/customisation.nix:173:10:
          172|       in
          173|       if isAttrs result then
             |          ^
          174|         result

       … from call site
         at /nix/store/dz79hkzhfjqv80a8sp43ldndgsc8fan4-source/lib/customisation.nix:163:18:
          162|       let
          163|         result = f origArgs;
             |                  ^
          164|

       error: function 'anonymous lambda' called with unexpected argument 'withAWS'
       at /nix/store/dz79hkzhfjqv80a8sp43ldndgsc8fan4-source/pkgs/tools/package-management/nix/modular/packaging/everything.nix:1:1:
            1| {
             | ^
            2|   lib,
```
