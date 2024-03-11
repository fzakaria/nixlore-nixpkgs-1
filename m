From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/21] make-derivation.nix: Make makeDerivationArguments responsible for enableParallelBuilding
Date: Mon, 11 Mar 2024 20:11:19 +0000
Message-ID: <295105.patch.b2071093e47d@nixpkgs.nixlore.dev>
In-Reply-To: <295105@nixpkgs.nixlore.dev>
References: <295105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295105/commits/b2071093e47dad485fe993c29836254d3d4d46b9
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 26808419a11d..34bdf57634e3 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -116,7 +116,7 @@ let
     else drv;
 
   # Subset of argument, matching mkDerivation below
-  makeDerivationArgument = { cmakeFlags, mesonFlags, enableParallelBuilding, hardeningDisable, hardeningEnable, enabledHardeningOptions, __darwinAllowLocalNetworking }:
+  makeDerivationArgument = { cmakeFlags, mesonFlags, hardeningDisable, hardeningEnable, enabledHardeningOptions, __darwinAllowLocalNetworking }:
   attrs@{
     separateDebugInfo ? false,
     outputs ? [ "out" ],
@@ -172,6 +172,8 @@ let
       (stdenv.hostPlatform != stdenv.buildPlatform || config.configurePlatformsByDefault)
       [ "build" "host" ],
 
+    enableParallelBuilding ? config.enableParallelBuildingByDefault,
+
     # TODO(@Ericson2314): Make unconditional / resolve #33599
     # Check phase
     doCheck ? config.doCheckByDefault or false,
@@ -479,8 +481,6 @@ let
   cmakeFlags ? []
 , mesonFlags ? []
 
-, enableParallelBuilding ? config.enableParallelBuildingByDefault
-
 , meta ? {}
 , passthru ? {}
 , pos ? # position used in error messages and for meta.position
@@ -551,7 +551,7 @@ else let
   envIsExportable = isAttrs env && !isDerivation env;
 
   derivationArg = makeDerivationArgument
-    { inherit cmakeFlags mesonFlags enableParallelBuilding hardeningDisable hardeningEnable enabledHardeningOptions __darwinAllowLocalNetworking; }
+    { inherit cmakeFlags mesonFlags hardeningDisable hardeningEnable enabledHardeningOptions __darwinAllowLocalNetworking; }
     (removeAttrs
       attrs
         (["meta" "passthru" "pos"]
