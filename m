From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.nix_2_26: fix cross
Date: Wed, 26 Mar 2025 17:02:27 +0000
Message-ID: <392832.c2755120361@nixpkgs.nixlore.dev>
In-Reply-To: <392832@nixpkgs.nixlore.dev>
References: <392832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392832#issuecomment-2755120361
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke eval. Reverting for now.
```
❯ nom-build pkgs/top-level/release.nix -A tarball
error:
       … while evaluating an expression to select 'drvPath' on it
         at «internal»:1:552:
       … while calling the 'derivationStrict' builtin
         at «internal»:1:208:
       … while evaluating derivation 'nixpkgs-tarball-25.05pre1234.abcdef'
         whose name attribute is located at /home/k900/gh/NixOS/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:375:7

       … while evaluating attribute 'buildInputs' of derivation 'nixpkgs-tarball-25.05pre1234.abcdef'
         at /home/k900/gh/NixOS/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:422:7:
          421|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          422|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          423|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

       … while calling the 'getAttr' builtin
         at «internal»:1:500:
       … while calling the 'derivationStrict' builtin
         at «internal»:1:208:
       … while evaluating derivation 'nixpkgs-lib-tests'
         whose name attribute is located at /home/k900/gh/NixOS/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:375:7

       … while evaluating attribute 'paths' of derivation 'nixpkgs-lib-tests'
         at /home/k900/gh/NixOS/nixpkgs/pkgs/build-support/trivial-builders/default.nix:542:9:
          541|         inherit preferLocalBuild allowSubstitutes;
          542|         paths = mapPaths (path: "${path}${stripPrefix}") paths;
             |         ^
          543|         passAsFile = [ "paths" ];

       … while calling anonymous lambda
         at /home/k900/gh/NixOS/nixpkgs/pkgs/build-support/trivial-builders/default.nix:534:33:
          533|     let
          534|       mapPaths = f: paths: map (path:
             |                                 ^
          535|         if path == null then null

       … from call site
         at /home/k900/gh/NixOS/nixpkgs/pkgs/build-support/trivial-builders/default.nix:537:14:
          536|         else if isList path then mapPaths f path
          537|         else f path
             |              ^
          538|       ) paths;

       … while calling anonymous lambda
         at /home/k900/gh/NixOS/nixpkgs/pkgs/build-support/trivial-builders/default.nix:542:27:
          541|         inherit preferLocalBuild allowSubstitutes;
          542|         paths = mapPaths (path: "${path}${stripPrefix}") paths;
             |                           ^
          543|         passAsFile = [ "paths" ];

       … while calling the 'getAttr' builtin
         at «internal»:1:500:
       … while calling the 'derivationStrict' builtin
         at «internal»:1:208:
       … while evaluating the derivation attribute 'name'
         at /home/k900/gh/NixOS/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:375:7:
          374|     // (optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          375|       name =
             |       ^
          376|         let

       … while evaluating the `name` attribute passed to builtins.derivationStrict

       … from call site
         at /home/k900/gh/NixOS/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:393:9:
          392|         in
          393|         lib.strings.sanitizeDerivationName (
             |         ^
          394|           if attrs ? name

       … while calling anonymous lambda
         at /home/k900/gh/NixOS/nixpkgs/lib/strings.nix:2704:3:
         2703|   in
         2704|   string:
             |   ^
         2705|   # First detect the common case of already valid strings, to speed those up

       … while evaluating a branch condition
         at /home/k900/gh/NixOS/nixpkgs/lib/strings.nix:2706:3:
         2705|   # First detect the common case of already valid strings, to speed those up
         2706|   if stringLength string <= 207 && okRegex string != null
             |   ^
         2707|   then unsafeDiscardStringContext string

       … in the left operand of the AND (&&) operator
         at /home/k900/gh/NixOS/nixpkgs/lib/strings.nix:2706:33:
         2705|   # First detect the common case of already valid strings, to speed those up
         2706|   if stringLength string <= 207 && okRegex string != null
             |                                 ^
         2707|   then unsafeDiscardStringContext string

       … in the argument of the not operator
         at /home/k900/gh/NixOS/nixpkgs/lib/strings.nix:2706:26:
         2705|   # First detect the common case of already valid strings, to speed those up
         2706|   if stringLength string <= 207 && okRegex string != null
             |                          ^
         2707|   then unsafeDiscardStringContext string

       … while calling the 'lessThan' builtin
         at /home/k900/gh/NixOS/nixpkgs/lib/strings.nix:2706:26:
         2705|   # First detect the common case of already valid strings, to speed those up
         2706|   if stringLength string <= 207 && okRegex string != null
             |                          ^
         2707|   then unsafeDiscardStringContext string

       … while calling the 'stringLength' builtin
         at /home/k900/gh/NixOS/nixpkgs/lib/strings.nix:2706:6:
         2705|   # First detect the common case of already valid strings, to speed those up
         2706|   if stringLength string <= 207 && okRegex string != null
             |      ^
         2707|   then unsafeDiscardStringContext string

       … while evaluating the attribute 'name'
         at /home/k900/gh/NixOS/nixpkgs/pkgs/build-support/trivial-builders/default.nix:63:30:
           62|         enableParallelBuilding = true;
           63|         inherit buildCommand name;
             |                              ^
           64|         passAsFile = [ "buildCommand" ]

       … while evaluating an expression to select 'version' on it
         at /home/k900/gh/NixOS/nixpkgs/lib/tests/test-with-nix.nix:17:42:
           16|
           17| pkgs.runCommand "nixpkgs-lib-tests-nix-${nix.version}"
             |                                          ^
           18|   {

       … from call site
         at /home/k900/gh/NixOS/nixpkgs/lib/tests/release.nix:8:65:
            7|   nix ? pkgs-nixVersions.stable,
            8|   nixVersions ? [ pkgs-nixVersions.minimum nix pkgs-nixVersions.latest ],
             |                                                                 ^
            9|   pkgs-nixVersions ? import ./nix-for-tests.nix { pkgs = pkgsBB; },

       … while calling anonymous lambda
         at /home/k900/gh/NixOS/nixpkgs/lib/tests/nix-for-tests.nix:15:6:
           14| builtins.mapAttrs (
           15|   _: pkg: if builtins.isAttrs pkg then pkg.override { withAWS = false; } else pkg
             |      ^
           16| ) pkgs.nixVersions

       … while calling a functor (an attribute set with a '__functor' attribute)
         at /home/k900/gh/NixOS/nixpkgs/lib/tests/nix-for-tests.nix:15:40:
           14| builtins.mapAttrs (
           15|   _: pkg: if builtins.isAttrs pkg then pkg.override { withAWS = false; } else pkg
             |                                        ^
           16| ) pkgs.nixVersions

       … from call site
         at /home/k900/gh/NixOS/nixpkgs/lib/trivial.nix:1000:7:
          999|     { # TODO: Should we add call-time "type" checking like built in?
         1000|       __functor = self: f;
             |       ^
         1001|       __functionArgs = args;

       … while calling anonymous lambda
         at /home/k900/gh/NixOS/nixpkgs/lib/customisation.nix:169:36:
          168|         # Re-call the function but with different arguments
          169|         overrideArgs = mirrorArgs (newArgs: makeOverridable f (overrideWith newArgs));
             |                                    ^
          170|         # Change the result of the function call by applying g to it

       … while calling a functor (an attribute set with a '__functor' attribute)
         at /home/k900/gh/NixOS/nixpkgs/lib/customisation.nix:169:45:
          168|         # Re-call the function but with different arguments
          169|         overrideArgs = mirrorArgs (newArgs: makeOverridable f (overrideWith newArgs));
             |                                             ^
          170|         # Change the result of the function call by applying g to it

       … from call site
         at /home/k900/gh/NixOS/nixpkgs/lib/trivial.nix:1000:7:
          999|     { # TODO: Should we add call-time "type" checking like built in?
         1000|       __functor = self: f;
             |       ^
         1001|       __functionArgs = args;

       … while calling anonymous lambda
         at /home/k900/gh/NixOS/nixpkgs/lib/customisation.nix:161:7:
          160|     mirrorArgs (
          161|       origArgs:
             |       ^
          162|       let

       … while evaluating a branch condition
         at /home/k900/gh/NixOS/nixpkgs/lib/customisation.nix:173:7:
          172|       in
          173|       if isAttrs result then
             |       ^
          174|         result

       … while calling the 'isAttrs' builtin
         at /home/k900/gh/NixOS/nixpkgs/lib/customisation.nix:173:10:
          172|       in
          173|       if isAttrs result then
             |          ^
          174|         result

       … from call site
         at /home/k900/gh/NixOS/nixpkgs/lib/customisation.nix:163:18:
          162|       let
          163|         result = f origArgs;
             |                  ^
          164|

       error: function 'anonymous lambda' called with unexpected argument 'withAWS'
       at /home/k900/gh/NixOS/nixpkgs/pkgs/tools/package-management/nix/vendor/2_26/packaging/everything.nix:1:1:
            1| {
             | ^
            2|   lib,
```
