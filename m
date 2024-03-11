From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/21] make-derivation.nix: Make makeDerivationArguments responsible for configurePlatforms
Date: Mon, 11 Mar 2024 20:11:17 +0000
Message-ID: <295105.patch.c5136c2e74c8@nixpkgs.nixlore.dev>
In-Reply-To: <295105@nixpkgs.nixlore.dev>
References: <295105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295105/commits/c5136c2e74c88316644fe13a0235afa957fbb602
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 2d583f4de94a..9fa7f1210c0b 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -116,7 +116,7 @@ let
     else drv;
 
   # Subset of argument, matching mkDerivation below
-  makeDerivationArgument = { configureFlags, configurePlatforms, cmakeFlags, mesonFlags, __contentAddressed, enableParallelBuilding, hardeningDisable, hardeningEnable, enabledHardeningOptions, __darwinAllowLocalNetworking }:
+  makeDerivationArgument = { cmakeFlags, mesonFlags, __contentAddressed, enableParallelBuilding, hardeningDisable, hardeningEnable, enabledHardeningOptions, __darwinAllowLocalNetworking }:
   attrs@{
     separateDebugInfo ? false,
     outputs ? [ "out" ],
@@ -161,6 +161,13 @@ let
     patches ? [],
 
     configureFlags ? [],
+    # Target is not included by default because most programs don't care.
+    # Including it then would cause needless mass rebuilds.
+    #
+    # TODO(@Ericson2314): Make [ "build" "host" ] always the default / resolve #87909
+    configurePlatforms ? optionals
+      (stdenv.hostPlatform != stdenv.buildPlatform || config.configurePlatformsByDefault)
+      [ "build" "host" ],
 
     # TODO(@Ericson2314): Make unconditional / resolve #33599
     # Check phase
@@ -468,13 +475,6 @@ let
 # Configure Phase
   cmakeFlags ? []
 , mesonFlags ? []
-, # Target is not included by default because most programs don't care.
-  # Including it then would cause needless mass rebuilds.
-  #
-  # TODO(@Ericson2314): Make [ "build" "host" ] always the default / resolve #87909
-  configurePlatforms ? optionals
-    (stdenv.hostPlatform != stdenv.buildPlatform || config.configurePlatformsByDefault)
-    [ "build" "host" ]
 
 , enableParallelBuilding ? config.enableParallelBuildingByDefault
 
@@ -552,7 +552,7 @@ else let
   envIsExportable = isAttrs env && !isDerivation env;
 
   derivationArg = makeDerivationArgument
-    { inherit configurePlatforms cmakeFlags mesonFlags __contentAddressed enableParallelBuilding hardeningDisable hardeningEnable enabledHardeningOptions __darwinAllowLocalNetworking; }
+    { inherit cmakeFlags mesonFlags __contentAddressed enableParallelBuilding hardeningDisable hardeningEnable enabledHardeningOptions __darwinAllowLocalNetworking; }
     (removeAttrs
       attrs
         (["meta" "passthru" "pos"]
