From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] androidndkPkgs: Fix unsupported hardening flags & rename `androidndkPkgs_23b`
Date: Mon, 22 Jul 2024 01:15:43 +0000
Message-ID: <328791.c2241870100@nixpkgs.nixlore.dev>
In-Reply-To: <328791@nixpkgs.nixlore.dev>
References: <328791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328791#issuecomment-2241870100
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, I cannot try this PR due to this error because I use aarch64-linux and don't have a working x86_64-linux machine:
```
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'hello-armv7a-unknown-linux-androideabi-2.12.1'
         whose name attribute is located at /nix/store/dplws54x3jakgi5wvwx9dpdnbsinf8aa-source/pkgs/stdenv/generic/make-derivation.nix:334:7

       … while evaluating attribute 'stdenv' of derivation 'hello-armv7a-unknown-linux-androideabi-2.12.1'

         at /nix/store/dplws54x3jakgi5wvwx9dpdnbsinf8aa-source/pkgs/stdenv/generic/make-derivation.nix:363:14:

          362|       args = attrs.args or ["-e" (attrs.builder or ./default-builder.sh)];
          363|       inherit stdenv;
             |              ^
          364|

       … while evaluating derivation 'stdenv-linux'
         whose name attribute is located at /nix/store/dplws54x3jakgi5wvwx9dpdnbsinf8aa-source/pkgs/stdenv/generic/default.nix:93:14

       … while evaluating attribute 'defaultNativeBuildInputs' of derivation 'stdenv-linux'

         at /nix/store/dplws54x3jakgi5wvwx9dpdnbsinf8aa-source/pkgs/stdenv/generic/default.nix:126:14:

          125|
          126|       inherit initialPath shell
             |              ^
          127|         defaultNativeBuildInputs defaultBuildInputs;

       … from call site

         at /nix/store/dplws54x3jakgi5wvwx9dpdnbsinf8aa-source/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix:125:11:

          124|
          125|   clang = wrapCCWith {
             |           ^
          126|     cc = binaries // {

       … while calling 'wrapCCWith'

         at /nix/store/dplws54x3jakgi5wvwx9dpdnbsinf8aa-source/pkgs/top-level/all-packages.nix:16710:5:

        16709|   wrapCCWith =
        16710|     { cc
             |     ^
        16711|     , # This should be the only bintools runtime dep with this sort of logic. The

       … from call site

         at /nix/store/dplws54x3jakgi5wvwx9dpdnbsinf8aa-source/pkgs/top-level/all-packages.nix:16729:7:

        16728|     } @ extraArgs:
        16729|       callPackage ../build-support/cc-wrapper (let self = {
             |       ^
        16730|     nativeTools = stdenv.targetPlatform == stdenv.hostPlatform && stdenv.cc.nativeTools or false;

       … while calling 'callPackageWith'

         at /nix/store/dplws54x3jakgi5wvwx9dpdnbsinf8aa-source/lib/customisation.nix:212:35:

          211|   */
          212|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          213|     let

       … from call site

         at /nix/store/dplws54x3jakgi5wvwx9dpdnbsinf8aa-source/lib/trivial.nix:955:7:

          954|     { # TODO: Should we add call-time "type" checking like built in?
          955|       __functor = self: f;
             |       ^
          956|       __functionArgs = args;

       … while calling anonymous lambda

         at /nix/store/dplws54x3jakgi5wvwx9dpdnbsinf8aa-source/lib/customisation.nix:136:17:

          135|     in
          136|     mirrorArgs (origArgs:
             |                 ^
          137|     let

       … from call site

         at /nix/store/dplws54x3jakgi5wvwx9dpdnbsinf8aa-source/lib/customisation.nix:138:16:

          137|     let
          138|       result = f origArgs;
             |                ^
          139|

       … while calling anonymous lambda

         at /nix/store/dplws54x3jakgi5wvwx9dpdnbsinf8aa-source/pkgs/build-support/cc-wrapper/default.nix:8:1:

            7|
            8| { name ? ""
             | ^
            9| , lib

       … while evaluating derivation 'bionic-prebuilt'
         whose name attribute is located at /nix/store/dplws54x3jakgi5wvwx9dpdnbsinf8aa-source/pkgs/stdenv/generic/make-derivation.nix:334:7

       … while evaluating attribute 'buildCommand' of derivation 'bionic-prebuilt'

         at /nix/store/dplws54x3jakgi5wvwx9dpdnbsinf8aa-source/pkgs/build-support/trivial-builders/default.nix:68:16:

           67|         enableParallelBuilding = true;
           68|         inherit buildCommand name;
             |                ^
           69|         passAsFile = [ "buildCommand" ]

       … from call site

         at /nix/store/dplws54x3jakgi5wvwx9dpdnbsinf8aa-source/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix:44:15:

           43|
           44|   buildInfo = ndkBuildInfoFun stdenv.buildPlatform;
             |               ^
           45|   targetInfo = ndkTargetInfoFun stdenv.targetPlatform;

       … while calling 'ndkBuildInfoFun'

         at /nix/store/dplws54x3jakgi5wvwx9dpdnbsinf8aa-source/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix:14:21:

           13|   #
           14|   ndkBuildInfoFun = { config, ... }: {
             |                     ^
           15|     x86_64-apple-darwin = {

       error: Android NDK doesn't support building on aarch64-unknown-linux-gnu, as far as we know
```
