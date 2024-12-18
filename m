From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] sportstracker: init at 8.0.1
Date: Wed, 18 Dec 2024 16:59:32 +0000
Message-ID: <366168.c2551838595@nixpkgs.nixlore.dev>
In-Reply-To: <366168@nixpkgs.nixlore.dev>
References: <366168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366168#issuecomment-2551838595
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this breaks eval on darwin -- (nixpkgs-review and nix-instantiate tho GHA seems to be ok)
```nix
# pkgs/by-name/sp/sportstracker/package.nix
 jdkWithJFX = jdk21.override {
    enableJavaFX = true;
    openjfx21 = openjfx21.override { withWebKit = true; };  #  <-- this breaks darwin
  }
```
nix-instantiate -A sportstracker --system aarch64-darwin --show-trace
```
warning: ignoring the client-specified setting 'system', because it is a restricted setting and you are not a trusted user
error:
       … in the condition of the assert statement
         at /Users/rob/src/nixpkgs.1/lib/customisation.nix:365:17:
          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |                 ^
          366|       outPath = assert condition; drv.outPath;

       … from call site
         at /Users/rob/src/nixpkgs.1/pkgs/stdenv/generic/make-derivation.nix:570:14:
          569|   };
          570|   validity = checkMeta.assertValidity { inherit meta attrs; };
             |              ^
          571|

       … while calling 'assertValidity'
         at /Users/rob/src/nixpkgs.1/pkgs/stdenv/generic/check-meta.nix:501:20:
          500|
          501|   assertValidity = { meta, attrs }: let
             |                    ^
          502|       validity = checkValidity attrs;

       … while evaluating a branch condition
         at /Users/rob/src/nixpkgs.1/pkgs/stdenv/generic/check-meta.nix:504:6:
          503|       inherit (validity) valid;
          504|   in if validity ? handled then validity else validity // {
             |      ^
          505|       # Throw an error if trying to evaluate a non-valid derivation

       … from call site
         at /Users/rob/src/nixpkgs.1/pkgs/stdenv/generic/check-meta.nix:502:18:
          501|   assertValidity = { meta, attrs }: let
          502|       validity = checkValidity attrs;
             |                  ^
          503|       inherit (validity) valid;

       … while calling anonymous lambda
         at /Users/rob/src/nixpkgs.1/pkgs/stdenv/generic/check-meta.nix:400:5:
          399|     in
          400|     attrs:
             |     ^
          401|     # Check meta attribute types first, to make sure it is always called even when there are other issues

       … while evaluating a branch condition
         at /Users/rob/src/nixpkgs.1/pkgs/stdenv/generic/check-meta.nix:422:10:
          421|       { valid = "no"; reason = "broken"; errormsg = "is marked as broken"; }
          422|     else if !allowUnsupportedSystem && hasUnsupportedPlatform attrs then
             |          ^
          423|       let toPretty' = toPretty {

       … in the right operand of the AND (&&) operator
         at /Users/rob/src/nixpkgs.1/pkgs/stdenv/generic/check-meta.nix:422:37:
          421|       { valid = "no"; reason = "broken"; errormsg = "is marked as broken"; }
          422|     else if !allowUnsupportedSystem && hasUnsupportedPlatform attrs then
             |                                     ^
          423|       let toPretty' = toPretty {

       … from call site
         at /Users/rob/src/nixpkgs.1/pkgs/stdenv/generic/check-meta.nix:422:40:
          421|       { valid = "no"; reason = "broken"; errormsg = "is marked as broken"; }
          422|     else if !allowUnsupportedSystem && hasUnsupportedPlatform attrs then
             |                                        ^
          423|       let toPretty' = toPretty {

       … while calling 'hasUnsupportedPlatform'
         at /Users/rob/src/nixpkgs.1/pkgs/stdenv/generic/check-meta.nix:105:5:
          104|   hasUnsupportedPlatform =
          105|     pkg: !(availableOn hostPlatform pkg);
             |     ^
          106|

       … in the argument of the not operator
         at /Users/rob/src/nixpkgs.1/pkgs/stdenv/generic/check-meta.nix:105:12:
          104|   hasUnsupportedPlatform =
          105|     pkg: !(availableOn hostPlatform pkg);
             |            ^
          106|

       … from call site
         at /Users/rob/src/nixpkgs.1/pkgs/stdenv/generic/check-meta.nix:105:12:
          104|   hasUnsupportedPlatform =
          105|     pkg: !(availableOn hostPlatform pkg);
             |            ^
          106|

       … while calling 'availableOn'
         at /Users/rob/src/nixpkgs.1/lib/meta.nix:289:27:
          288|   */
          289|   availableOn = platform: pkg:
             |                           ^
          290|     ((!pkg?meta.platforms) || any (platformMatch platform) pkg.meta.platforms) &&

       … in the left operand of the AND (&&) operator
         at /Users/rob/src/nixpkgs.1/lib/meta.nix:290:80:
          289|   availableOn = platform: pkg:
          290|     ((!pkg?meta.platforms) || any (platformMatch platform) pkg.meta.platforms) &&
             |                                                                                ^
          291|     all (elem: !platformMatch platform elem) (pkg.meta.badPlatforms or []);

       … in the right operand of the OR (||) operator
         at /Users/rob/src/nixpkgs.1/lib/meta.nix:290:28:
          289|   availableOn = platform: pkg:
          290|     ((!pkg?meta.platforms) || any (platformMatch platform) pkg.meta.platforms) &&
             |                            ^
          291|     all (elem: !platformMatch platform elem) (pkg.meta.badPlatforms or []);

       … while calling the 'any' builtin
         at /Users/rob/src/nixpkgs.1/lib/meta.nix:290:31:
          289|   availableOn = platform: pkg:
          290|     ((!pkg?meta.platforms) || any (platformMatch platform) pkg.meta.platforms) &&
             |                               ^
          291|     all (elem: !platformMatch platform elem) (pkg.meta.badPlatforms or []);

       … while evaluating the attribute 'meta.platforms'
         at /Users/rob/src/nixpkgs.1/pkgs/by-name/ma/maven/build-maven-package.nix:103:5:
          102|   meta = args.meta or { } // {
          103|     platforms = args.meta.platforms or maven.meta.platforms;
             |     ^
          104|   };

       … while evaluating the attribute 'meta.platforms'
         at /Users/rob/src/nixpkgs.1/pkgs/by-name/sp/sportstracker/package.nix:95:5:
           94|     maintainers = with lib.maintainers; [ tomasajt ];
           95|     platforms = jdkWithJFX.meta.platforms;
             |     ^
           96|   };

       … while calling a functor (an attribute set with a '__functor' attribute)
         at /Users/rob/src/nixpkgs.1/pkgs/by-name/sp/sportstracker/package.nix:14:16:
           13| let
           14|   jdkWithJFX = jdk21.override {
             |                ^
           15|     enableJavaFX = true;

       … from call site
         at /Users/rob/src/nixpkgs.1/lib/trivial.nix:966:7:
          965|     { # TODO: Should we add call-time "type" checking like built in?
          966|       __functor = self: f;
             |       ^
          967|       __functionArgs = args;

       … while calling anonymous lambda
         at /Users/rob/src/nixpkgs.1/lib/customisation.nix:144:34:
          143|       # Re-call the function but with different arguments
          144|       overrideArgs = mirrorArgs (newArgs: makeOverridable f (overrideWith newArgs));
             |                                  ^
          145|       # Change the result of the function call by applying g to it

       … while calling a functor (an attribute set with a '__functor' attribute)
         at /Users/rob/src/nixpkgs.1/lib/customisation.nix:144:43:
          143|       # Re-call the function but with different arguments
          144|       overrideArgs = mirrorArgs (newArgs: makeOverridable f (overrideWith newArgs));
             |                                           ^
          145|       # Change the result of the function call by applying g to it

       … from call site
         at /Users/rob/src/nixpkgs.1/lib/trivial.nix:966:7:
          965|     { # TODO: Should we add call-time "type" checking like built in?
          966|       __functor = self: f;
             |       ^
          967|       __functionArgs = args;

       … while calling anonymous lambda
         at /Users/rob/src/nixpkgs.1/lib/customisation.nix:136:17:
          135|     in
          136|     mirrorArgs (origArgs:
             |                 ^
          137|     let

       … while evaluating a branch condition
         at /Users/rob/src/nixpkgs.1/lib/customisation.nix:148:7:
          147|     in
          148|       if isAttrs result then
             |       ^
          149|         result // {

       … while calling the 'isAttrs' builtin
         at /Users/rob/src/nixpkgs.1/lib/customisation.nix:148:10:
          147|     in
          148|       if isAttrs result then
             |          ^
          149|         result // {

       … from call site
         at /Users/rob/src/nixpkgs.1/lib/customisation.nix:138:16:
          137|     let
          138|       result = f origArgs;
             |                ^
          139|

       … while calling anonymous lambda
         at /Users/rob/src/nixpkgs.1/pkgs/development/compilers/zulu/21.nix:1:1:
            1| {
             | ^
            2|   callPackage,

       … from call site
         at /Users/rob/src/nixpkgs.1/pkgs/development/compilers/zulu/21.nix:7:1:
            6|
            7| callPackage ./common.nix (
             | ^
            8|   {

       … while calling 'callPackageWith'
         at /Users/rob/src/nixpkgs.1/lib/customisation.nix:212:35:
          211|   */
          212|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          213|     let

       … while calling a functor (an attribute set with a '__functor' attribute)
         at /Users/rob/src/nixpkgs.1/lib/customisation.nix:264:13:
          263|     in if missingArgs == {}
          264|        then makeOverridable f allArgs
             |             ^
          265|        # This needs to be an abort so it can't be caught with `builtins.tryEval`,

       … from call site
         at /Users/rob/src/nixpkgs.1/lib/trivial.nix:966:7:
          965|     { # TODO: Should we add call-time "type" checking like built in?
          966|       __functor = self: f;
             |       ^
          967|       __functionArgs = args;

       … while calling anonymous lambda
         at /Users/rob/src/nixpkgs.1/lib/customisation.nix:136:17:
          135|     in
          136|     mirrorArgs (origArgs:
             |                 ^
          137|     let

       … while evaluating a branch condition
         at /Users/rob/src/nixpkgs.1/lib/customisation.nix:148:7:
          147|     in
          148|       if isAttrs result then
             |       ^
          149|         result // {

       … while calling the 'isAttrs' builtin
         at /Users/rob/src/nixpkgs.1/lib/customisation.nix:148:10:
          147|     in
          148|       if isAttrs result then
             |          ^
          149|         result // {

       … from call site
         at /Users/rob/src/nixpkgs.1/lib/customisation.nix:138:16:
          137|     let
          138|       result = f origArgs;
             |                ^
          139|

       error: function 'anonymous lambda' called with unexpected argument 'openjfx21'
       at /Users/rob/src/nixpkgs.1/pkgs/development/compilers/zulu/common.nix:1:1:
            1| {
             | ^
            2|   lib,
```
