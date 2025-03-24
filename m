From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] build-support/php: support `lib.extendMkDerivation` for `php.mkComposerVendor`
Date: Mon, 24 Mar 2025 14:25:05 +0000
Message-ID: <392722.patch.b2ed58ead2c3@nixpkgs.nixlore.dev>
In-Reply-To: <392722@nixpkgs.nixlore.dev>
References: <392722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392722/commits/b2ed58ead2c3646a63fe5fc79128de4f43571c35
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inspired from https://github.com/NixOS/nixpkgs/pull/382550

Context: https://github.com/NixOS/nixpkgs/pull/234651
(cherry picked from commit cd850d57e0df12812af9fdb060671ff9873714b8)
---
 .../php/builders/v2/build-composer-vendor.nix | 84 +++++++++----------
 1 file changed, 39 insertions(+), 45 deletions(-)

diff --git a/pkgs/build-support/php/builders/v2/build-composer-vendor.nix b/pkgs/build-support/php/builders/v2/build-composer-vendor.nix
index 75f93d066f83..c66dedb614da 100644
--- a/pkgs/build-support/php/builders/v2/build-composer-vendor.nix
+++ b/pkgs/build-support/php/builders/v2/build-composer-vendor.nix
@@ -2,86 +2,77 @@
   stdenvNoCC,
   lib,
   php,
-}:
+}@toplevel:
 
 let
   mkComposerVendorOverride =
-    /*
-      We cannot destruct finalAttrs since the attrset below is used to construct it
-      and Nix currently does not support lazy attribute names.
-      {
-      php ? null,
-      composer ? null,
-      composerLock ? "composer.lock",
-      src,
-      vendorHash,
+    finalAttrs:
+    {
+      php ? toplevel.php,
+      composer ? toplevel.php.packages.composer,
+      composerLock,
+      vendorHash ? null,
+      composerNoDev ? true,
+      composerNoPlugins ? true,
+      composerNoScripts ? true,
+      composerStrictValidation ? true,
+      buildInputs ? [ ],
+      nativeBuildInputs ? [ ],
+      dontPatchShebangs ? true,
+      strictDeps ? true,
+      doCheck ? true,
+      doInstallCheck ? false,
       ...
-      }@finalAttrs:
-    */
-    finalAttrs: previousAttrs:
-
-    let
-      phpDrv = finalAttrs.php or php;
-      composer = finalAttrs.composer or phpDrv.packages.composer;
-    in
-    assert (lib.assertMsg (previousAttrs ? src) "mkComposerVendor expects src argument.");
-    assert (lib.assertMsg (previousAttrs ? vendorHash) "mkComposerVendor expects vendorHash argument.");
-    assert (lib.assertMsg (previousAttrs ? version) "mkComposerVendor expects version argument.");
-    assert (lib.assertMsg (previousAttrs ? pname) "mkComposerVendor expects pname argument.");
+    }@args:
+    assert (lib.assertMsg (args ? src) "mkComposerVendor expects src argument.");
+    assert (lib.assertMsg (args ? vendorHash) "mkComposerVendor expects vendorHash argument.");
+    assert (lib.assertMsg (args ? version) "mkComposerVendor expects version argument.");
+    assert (lib.assertMsg (args ? pname) "mkComposerVendor expects pname argument.");
     {
-      composerNoDev = previousAttrs.composerNoDev or true;
-      composerNoPlugins = previousAttrs.composerNoPlugins or true;
-      composerNoScripts = previousAttrs.composerNoScripts or true;
-      composerStrictValidation = previousAttrs.composerStrictValidation or true;
-
-      name = "${previousAttrs.pname}-composer-repository-${previousAttrs.version}";
+      name = "${args.pname}-composer-vendor-${args.version}";
 
       # See https://github.com/NixOS/nix/issues/6660
-      dontPatchShebangs = previousAttrs.dontPatchShebangs or true;
+      inherit dontPatchShebangs;
 
-      nativeBuildInputs = (previousAttrs.nativeBuildInputs or [ ]) ++ [
+      inherit buildInputs strictDeps doCheck;
+
+      nativeBuildInputs = nativeBuildInputs ++ [
         composer
-        phpDrv
-        phpDrv.composerHooks2.composerVendorHook
+        php
+        php.composerHooks2.composerVendorHook
       ];
 
-      buildInputs = previousAttrs.buildInputs or [ ];
-
-      strictDeps = previousAttrs.strictDeps or true;
-
       # Should we keep these empty phases?
       configurePhase =
-        previousAttrs.configurePhase or ''
+        args.configurePhase or ''
           runHook preConfigure
 
           runHook postConfigure
         '';
 
       buildPhase =
-        previousAttrs.buildPhase or ''
+        args.buildPhase or ''
           runHook preBuild
 
           runHook postBuild
         '';
 
-      doCheck = previousAttrs.doCheck or true;
       checkPhase =
-        previousAttrs.checkPhase or ''
+        args.checkPhase or ''
           runHook preCheck
 
           runHook postCheck
         '';
 
       installPhase =
-        previousAttrs.installPhase or ''
+        args.installPhase or ''
           runHook preInstall
 
           runHook postInstall
         '';
 
-      doInstallCheck = previousAttrs.doInstallCheck or false;
       installCheckPhase =
-        previousAttrs.installCheckPhase or ''
+        args.installCheckPhase or ''
           runHook preInstallCheck
 
           runHook postInstallCheck
@@ -90,7 +81,10 @@ let
       outputHashMode = "recursive";
       outputHashAlgo =
         if (finalAttrs ? vendorHash && finalAttrs.vendorHash != "") then null else "sha256";
-      outputHash = finalAttrs.vendorHash or "";
+      outputHash = vendorHash;
     };
 in
-args: (stdenvNoCC.mkDerivation args).overrideAttrs mkComposerVendorOverride
+lib.extendMkDerivation {
+  constructDrv = stdenvNoCC.mkDerivation;
+  extendDrvArgs = mkComposerVendorOverride;
+}
