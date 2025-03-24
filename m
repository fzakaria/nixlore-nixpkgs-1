From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] build-support/php: support `lib.extendMkDerivation` for `php.buildComposerProject2`
Date: Mon, 24 Mar 2025 14:25:04 +0000
Message-ID: <392722.patch.da8506773cb7@nixpkgs.nixlore.dev>
In-Reply-To: <392722@nixpkgs.nixlore.dev>
References: <392722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392722/commits/da8506773cb7893a47ce255cfc70e49a80490afd
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inspired from https://github.com/NixOS/nixpkgs/pull/382550

Context: https://github.com/NixOS/nixpkgs/pull/234651
(cherry picked from commit 862a3e90a063cdfd4f6ef06c7c9087eb8ad03c18)
---
 .../builders/v2/build-composer-project.nix    | 94 +++++++++++--------
 1 file changed, 54 insertions(+), 40 deletions(-)

diff --git a/pkgs/build-support/php/builders/v2/build-composer-project.nix b/pkgs/build-support/php/builders/v2/build-composer-project.nix
index bfbd2327812b..a777b8a830e2 100644
--- a/pkgs/build-support/php/builders/v2/build-composer-project.nix
+++ b/pkgs/build-support/php/builders/v2/build-composer-project.nix
@@ -3,100 +3,114 @@
   stdenvNoCC,
   lib,
   php,
-}:
+}@toplevel:
 
 let
   buildComposerProjectOverride =
-    finalAttrs: previousAttrs:
-
-    let
-      phpDrv = finalAttrs.php or php;
-      composer = finalAttrs.composer or phpDrv.packages.composer;
-    in
+    finalAttrs:
     {
-      composerLock = previousAttrs.composerLock or null;
-      composerNoDev = previousAttrs.composerNoDev or true;
-      composerNoPlugins = previousAttrs.composerNoPlugins or true;
-      composerNoScripts = previousAttrs.composerNoScripts or true;
-      composerStrictValidation = previousAttrs.composerStrictValidation or true;
-
-      nativeBuildInputs = (previousAttrs.nativeBuildInputs or [ ]) ++ [
+      php ? toplevel.php,
+      composer ? toplevel.php.packages.composer,
+      composerVendor ? null,
+      vendorHash ? null,
+      composerLock ? null,
+      composerNoDev ? true,
+      composerNoPlugins ? true,
+      composerNoScripts ? true,
+      composerStrictValidation ? true,
+      buildInputs ? [ ],
+      nativeBuildInputs ? [ ],
+      strictDeps ? true,
+      patches ? [ ],
+      doCheck ? true,
+      doInstallCheck ? true,
+      passthru ? { },
+      meta ? { },
+      ...
+    }@args:
+    {
+      inherit
+        patches
+        strictDeps
+        doCheck
+        doInstallCheck
+        ;
+      nativeBuildInputs = nativeBuildInputs ++ [
         composer
-        phpDrv
-        phpDrv.composerHooks2.composerInstallHook
+        php
+        php.composerHooks2.composerInstallHook
       ];
 
-      buildInputs = (previousAttrs.buildInputs or [ ]) ++ [ phpDrv ];
-
-      patches = previousAttrs.patches or [ ];
-      strictDeps = previousAttrs.strictDeps or true;
+      buildInputs = buildInputs ++ [ php ];
 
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
         '';
 
       composerVendor =
-        previousAttrs.composerVendor or (phpDrv.mkComposerVendor {
-          inherit composer;
+        args.composerVendor or (php.mkComposerVendor {
+          inherit
+            composer
+            composerLock
+            composerNoDev
+            composerNoPlugins
+            composerNoScripts
+            composerStrictValidation
+            vendorHash
+            ;
           inherit (finalAttrs)
             patches
             pname
             src
-            vendorHash
             version
             ;
-
-          composerLock = previousAttrs.composerLock or null;
-          composerNoDev = previousAttrs.composerNoDev or true;
-          composerNoPlugins = previousAttrs.composerNoPlugins or true;
-          composerNoScripts = previousAttrs.composerNoScripts or true;
-          composerStrictValidation = previousAttrs.composerStrictValidation or true;
         });
 
       # Projects providing a lockfile from upstream can be automatically updated.
-      passthru = previousAttrs.passthru or { } // {
+      passthru = passthru // {
         updateScript =
-          previousAttrs.passthru.updateScript
+          args.passthru.updateScript
             or (if finalAttrs.composerVendor.composerLock == null then nix-update-script { } else null);
       };
 
-      meta = previousAttrs.meta or { } // {
+      meta = meta // {
         platforms = lib.platforms.all;
       };
     };
 in
-args: (stdenvNoCC.mkDerivation args).overrideAttrs buildComposerProjectOverride
+lib.extendMkDerivation {
+  constructDrv = stdenvNoCC.mkDerivation;
+  extendDrvArgs = buildComposerProjectOverride;
+}
