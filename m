From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/21] make-derivation.nix: Make makeDerivationArguments responsible for doCheck and doInstallCheck
Date: Mon, 11 Mar 2024 20:11:13 +0000
Message-ID: <295105.patch.9120fe14111c@nixpkgs.nixlore.dev>
In-Reply-To: <295105@nixpkgs.nixlore.dev>
References: <295105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295105/commits/9120fe14111c705f8887c346ab11b63a61a85464
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 37 +++++++++++++------------
 1 file changed, 20 insertions(+), 17 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 89ddeadac128..4a1ab134c7f5 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -109,7 +109,7 @@ let
       attrs;
 
   # Subset of argument, matching mkDerivation below
-  makeDerivationArgument = { configureFlags, configurePlatforms, doCheck, cmakeFlags, mesonFlags, patches, doInstallCheck, __contentAddressed, enableParallelBuilding, hardeningDisable, hardeningEnable, enabledHardeningOptions, __darwinAllowLocalNetworking, unsafeDerivationToUntrackedOutpath }:
+  makeDerivationArgument = { configureFlags, configurePlatforms, cmakeFlags, mesonFlags, patches, __contentAddressed, enableParallelBuilding, hardeningDisable, hardeningEnable, enabledHardeningOptions, __darwinAllowLocalNetworking, unsafeDerivationToUntrackedOutpath }:
   attrs@{
     separateDebugInfo ? false,
     outputs ? [ "out" ],
@@ -151,9 +151,27 @@ let
     sandboxProfile ? "",
     propagatedSandboxProfile ? "",
 
+    # TODO(@Ericson2314): Make unconditional / resolve #33599
+    # Check phase
+    doCheck ? config.doCheckByDefault or false,
+
+    # TODO(@Ericson2314): Make unconditional / resolve #33599
+    # InstallCheck phase
+    doInstallCheck ? config.doCheckByDefault or false,
+
     ...
   }:
     let
+      # TODO(@oxij, @Ericson2314): This is here to keep the old semantics, remove when
+      # no package has `doCheck = true`.
+      doCheck' = doCheck && stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+      doInstallCheck' = doInstallCheck && stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+    in
+    let
+      # These intentionally shadow the original argument
+      doCheck = doCheck';
+      doInstallCheck = doInstallCheck';
+
       outputs' = outputs ++ optional separateDebugInfo' "debug";
       separateDebugInfo' = separateDebugInfo && stdenv.hostPlatform.isLinux;
       nativeBuildInputs' = nativeBuildInputs
@@ -448,14 +466,6 @@ let
     (stdenv.hostPlatform != stdenv.buildPlatform || config.configurePlatformsByDefault)
     [ "build" "host" ]
 
-# TODO(@Ericson2314): Make unconditional / resolve #33599
-# Check phase
-, doCheck ? config.doCheckByDefault or false
-
-# TODO(@Ericson2314): Make unconditional / resolve #33599
-# InstallCheck phase
-, doInstallCheck ? config.doCheckByDefault or false
-
 , enableParallelBuilding ? config.enableParallelBuildingByDefault
 
 , meta ? {}
@@ -497,11 +507,6 @@ assert attrs ? outputHash -> (
 );
 
 let
-  # TODO(@oxij, @Ericson2314): This is here to keep the old semantics, remove when
-  # no package has `doCheck = true`.
-  doCheck' = doCheck && stdenv.buildPlatform.canExecute stdenv.hostPlatform;
-  doInstallCheck' = doInstallCheck && stdenv.buildPlatform.canExecute stdenv.hostPlatform;
-
   # Turn a derivation into its outPath without a string context attached.
   # See the comment at the usage site.
   unsafeDerivationToUntrackedOutpath = drv:
@@ -542,13 +547,11 @@ then abort ("mkDerivation was called with unsupported hardening flags: " + lib.g
   inherit erroneousHardeningFlags hardeningDisable hardeningEnable knownHardeningFlags;
 })
 else let
-  doCheck = doCheck';
-  doInstallCheck = doInstallCheck';
 
   envIsExportable = isAttrs env && !isDerivation env;
 
   derivationArg = makeDerivationArgument
-    { inherit configureFlags configurePlatforms doCheck cmakeFlags mesonFlags patches doInstallCheck __contentAddressed enableParallelBuilding hardeningDisable hardeningEnable enabledHardeningOptions __darwinAllowLocalNetworking unsafeDerivationToUntrackedOutpath; }
+    { inherit configureFlags configurePlatforms cmakeFlags mesonFlags patches __contentAddressed enableParallelBuilding hardeningDisable hardeningEnable enabledHardeningOptions __darwinAllowLocalNetworking unsafeDerivationToUntrackedOutpath; }
     (removeAttrs
       attrs
         (["meta" "passthru" "pos"]
