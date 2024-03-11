From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/21] make-derivation.nix: Make makeDerivationArguments responsible for hardening
Date: Mon, 11 Mar 2024 20:11:20 +0000
Message-ID: <295105.patch.6aaf2c034846@nixpkgs.nixlore.dev>
In-Reply-To: <295105@nixpkgs.nixlore.dev>
References: <295105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295105/commits/6aaf2c034846983f7c61cea41a117249e3134a14
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears only relevant in a stdenv with a compiler. Should reconsider?
---
 pkgs/stdenv/generic/make-derivation.nix | 76 ++++++++++++-------------
 1 file changed, 37 insertions(+), 39 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 34bdf57634e3..553616e06c5e 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -116,7 +116,7 @@ let
     else drv;
 
   # Subset of argument, matching mkDerivation below
-  makeDerivationArgument = { cmakeFlags, mesonFlags, hardeningDisable, hardeningEnable, enabledHardeningOptions, __darwinAllowLocalNetworking }:
+  makeDerivationArgument = { cmakeFlags, mesonFlags, __darwinAllowLocalNetworking }:
   attrs@{
     separateDebugInfo ? false,
     outputs ? [ "out" ],
@@ -172,6 +172,9 @@ let
       (stdenv.hostPlatform != stdenv.buildPlatform || config.configurePlatformsByDefault)
       [ "build" "host" ],
 
+    hardeningEnable ? [],
+    hardeningDisable ? [],
+
     enableParallelBuilding ? config.enableParallelBuildingByDefault,
 
     # TODO(@Ericson2314): Make unconditional / resolve #33599
@@ -195,6 +198,38 @@ let
       doCheck = doCheck';
       doInstallCheck = doInstallCheck';
 
+      hardeningDisable' = if any (x: x == "fortify") hardeningDisable
+        # disabling fortify implies fortify3 should also be disabled
+        then unique (hardeningDisable ++ [ "fortify3" ])
+        else hardeningDisable;
+      knownHardeningFlags = [
+        "bindnow"
+        "format"
+        "fortify"
+        "fortify3"
+        "pic"
+        "pie"
+        "relro"
+        "stackprotector"
+        "strictoverflow"
+        "trivialautovarinit"
+        "zerocallusedregs"
+      ];
+      defaultHardeningFlags =
+        (if stdenv.hasCC then stdenv.cc else {}).defaultHardeningFlags or
+          # fallback safe-ish set of flags
+          (remove "pie" knownHardeningFlags);
+      enabledHardeningOptions =
+        if builtins.length erroneousHardeningFlags != 0
+        then abort ("mkDerivation was called with unsupported hardening flags: " + lib.generators.toPretty {} {
+          inherit erroneousHardeningFlags hardeningDisable hardeningEnable knownHardeningFlags;
+        })
+        else if builtins.elem "all" hardeningDisable'
+        then []
+        else subtractLists hardeningDisable' (defaultHardeningFlags ++ hardeningEnable);
+      # hardeningDisable additionally supports "all".
+      erroneousHardeningFlags = subtractLists knownHardeningFlags (hardeningEnable ++ remove "all" hardeningDisable);
+
       outputs' = outputs ++ optional separateDebugInfo' "debug";
       separateDebugInfo' = separateDebugInfo && stdenv.hostPlatform.isLinux;
       nativeBuildInputs' = nativeBuildInputs
@@ -491,9 +526,6 @@ let
       else builtins.unsafeGetAttrPos "name" attrs)
 , __darwinAllowLocalNetworking ? false
 
-, hardeningEnable ? []
-, hardeningDisable ? []
-
 # Experimental.  For simple packages mostly just works,
 # but for anything complex, be prepared to debug if enabling.
 , __structuredAttrs ? config.structuredAttrsByDefault or false
@@ -514,44 +546,10 @@ assert attrs ? outputHash -> (
 );
 
 let
-  hardeningDisable' = if any (x: x == "fortify") hardeningDisable
-    # disabling fortify implies fortify3 should also be disabled
-    then unique (hardeningDisable ++ [ "fortify3" ])
-    else hardeningDisable;
-  knownHardeningFlags = [
-    "bindnow"
-    "format"
-    "fortify"
-    "fortify3"
-    "pic"
-    "pie"
-    "relro"
-    "stackprotector"
-    "strictoverflow"
-    "trivialautovarinit"
-    "zerocallusedregs"
-  ];
-  defaultHardeningFlags =
-    (if stdenv.hasCC then stdenv.cc else {}).defaultHardeningFlags or
-      # fallback safe-ish set of flags
-      (remove "pie" knownHardeningFlags);
-  enabledHardeningOptions =
-    if builtins.elem "all" hardeningDisable'
-    then []
-    else subtractLists hardeningDisable' (defaultHardeningFlags ++ hardeningEnable);
-  # hardeningDisable additionally supports "all".
-  erroneousHardeningFlags = subtractLists knownHardeningFlags (hardeningEnable ++ remove "all" hardeningDisable);
-
-in if builtins.length erroneousHardeningFlags != 0
-then abort ("mkDerivation was called with unsupported hardening flags: " + lib.generators.toPretty {} {
-  inherit erroneousHardeningFlags hardeningDisable hardeningEnable knownHardeningFlags;
-})
-else let
-
   envIsExportable = isAttrs env && !isDerivation env;
 
   derivationArg = makeDerivationArgument
-    { inherit cmakeFlags mesonFlags hardeningDisable hardeningEnable enabledHardeningOptions __darwinAllowLocalNetworking; }
+    { inherit cmakeFlags mesonFlags __darwinAllowLocalNetworking; }
     (removeAttrs
       attrs
         (["meta" "passthru" "pos"]
