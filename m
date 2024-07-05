From: "Luke Worth" <luke.worth@bellroy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/20] chore: format with nixpkgs-fmt
Date: Fri, 05 Jul 2024 01:09:36 +0000
Message-ID: <324701.patch.19da3948d651@nixpkgs.nixlore.dev>
In-Reply-To: <324701@nixpkgs.nixlore.dev>
References: <324701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324701/commits/19da3948d6514e0024c6ae8d180a51ed9bead7c6
X-GitHub-Login: lrworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../browsers/chromium-bin/default.nix         |  32 +++---
 .../extract-darwin-app/default.nix            | 100 +++++++++---------
 2 files changed, 65 insertions(+), 67 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium-bin/default.nix b/pkgs/applications/networking/browsers/chromium-bin/default.nix
index e0ee7e3d3699..c8febfd84ab4 100644
--- a/pkgs/applications/networking/browsers/chromium-bin/default.nix
+++ b/pkgs/applications/networking/browsers/chromium-bin/default.nix
@@ -1,8 +1,8 @@
-{
-  lib,
-  extractDarwinApp,
-  fetchzip,
-  stdenv,
+{ lib
+, extractDarwinApp
+, fetchzip
+, stdenv
+,
 }:
 let
   specs = {
@@ -17,11 +17,11 @@ let
       version = "1171203";
     };
   };
-  spec = specs.${stdenv.hostPlatform.system} or ({
-      arch = "";
-      sha25 = "";
-      version = "";
-  });
+  spec = specs.${stdenv.hostPlatform.system} or {
+    arch = "";
+    sha25 = "";
+    version = "";
+  };
 in
 extractDarwinApp rec {
   appName = "Chromium";
@@ -35,11 +35,11 @@ extractDarwinApp rec {
 
   wrapBinary = true;
   packageMeta = {
-      description = "An open source web browser from Google";
-      platforms = builtins.attrNames specs;
-      license = lib.licenses.bsd3;
-      maintainers = with lib.maintainers; [
-        michaelCTS
-      ];
+    description = "An open source web browser from Google";
+    platforms = builtins.attrNames specs;
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      michaelCTS
+    ];
   };
 }
diff --git a/pkgs/build-support/extract-darwin-app/default.nix b/pkgs/build-support/extract-darwin-app/default.nix
index 78290a46d7c4..7106cb8c10a0 100644
--- a/pkgs/build-support/extract-darwin-app/default.nix
+++ b/pkgs/build-support/extract-darwin-app/default.nix
@@ -1,8 +1,7 @@
-{
-  lib,
-  stdenv,
-  makeWrapper,
-  undmg,
+{ lib
+, stdenv
+, makeWrapper
+, undmg
 }:
 
 /** A function to make a derivation from a darwin bundle
@@ -19,81 +18,80 @@
   */
 {
   /** ${appName}.app */
-  appName,
-  /** Name of the file found in ${appName}.app/Contents/MacOS/${binaryName}
+  appName
+, /** Name of the file found in ${appName}.app/Contents/MacOS/${binaryName}
     * to be executed
     * TODO: detect this automatically from the .plist file?
     */
-  binaryName,
-  pname,
-  version,
-  /** a nix path or derivation to be used as mkDerivation.src */
-  src,
-  /** The unpackPhase fails with many subfolders!
+  binaryName
+, pname
+, version
+, /** a nix path or derivation to be used as mkDerivation.src */
+  src
+, /** The unpackPhase fails with many subfolders!
     * Also set this if `src` is a .dmg or another archive
     *  that extracts to a folder containing multiple subfolders.
     * The assumption is made a folder named "$appName.app" exists.
     * Should you know the true name, use the `sourceRoot` option instead.
     */
-  srcHasManySubfolders ? false,
-  /** See `srcHasManySubfolders` */
-  sourceRoot ? null,
-  /** Whether to use makeWrapper for the binary.
+  srcHasManySubfolders ? false
+, /** See `srcHasManySubfolders` */
+  sourceRoot ? null
+, /** Whether to use makeWrapper for the binary.
     * For some packages symbolic links just don't work
     */
-  wrapBinary ? false,
-  /** The meta attribute passed to mkDerivation */
-  packageMeta ? {},
-  /** Can use a custom function e.g stdenvNoCC.mkDerivation */
-  derivationFunction ? stdenv.mkDerivation,
+  wrapBinary ? false
+, /** The meta attribute passed to mkDerivation */
+  packageMeta ? { }
+, /** Can use a custom function e.g stdenvNoCC.mkDerivation */
+  derivationFunction ? stdenv.mkDerivation
 }:
 let
   # Prefer sourceRoot over srcHasManySubfolders (if both are set)
-  _sourceRoot = (lib.findFirst ( el: el.condition) { value = null; } [
-    { condition = sourceRoot != null; value = sourceRoot ;}
+  _sourceRoot = (lib.findFirst (el: el.condition) { value = null; } [
+    { condition = sourceRoot != null; value = sourceRoot; }
     { condition = srcHasManySubfolders; value = "${appName}.app"; }
   ]).value;
 in
 derivationFunction (
-    # .dmg extracts have multiple folders
-    # the unpack phase requires only one folder
-    (lib.attrsets.optionalAttrs (lib.isString _sourceRoot) {
-      sourceRoot = _sourceRoot;
-    }) // {
+  # .dmg extracts have multiple folders
+  # the unpack phase requires only one folder
+  (lib.attrsets.optionalAttrs (lib.isString _sourceRoot) {
+    sourceRoot = _sourceRoot;
+  }) // {
     inherit pname version src;
     nativeBuildInputs = (lib.optional wrapBinary makeWrapper) ++ [ undmg ];
 
     installPhase = ''
-    appDir="$out/Applications/${appName}.app"
-    binDir="$appDir"/Contents/MacOS
+      appDir="$out/Applications/${appName}.app"
+      binDir="$appDir"/Contents/MacOS
 
-    mkdir -p $out/bin
-    if [[ -d Contents/ ]] ; then
-      # .dmg uses sourceRoot, which means PWD is already in the sourceRoot
-      # Passing a .app folder also means we've already cd'ed into the folder
-      mkdir -p $appDir
-      cp -r Contents $appDir
-    else
-      # expects a .app folder in the source folder
-      mkdir $out/Applications
-      cp -r ${appName}.app/ $appDir
-    fi
+      mkdir -p $out/bin
+      if [[ -d Contents/ ]] ; then
+        # .dmg uses sourceRoot, which means PWD is already in the sourceRoot
+        # Passing a .app folder also means we've already cd'ed into the folder
+        mkdir -p $appDir
+        cp -r Contents $appDir
+      else
+        # expects a .app folder in the source folder
+        mkdir $out/Applications
+        cp -r ${appName}.app/ $appDir
+      fi
 
-    # Make application available in bin/
-    if [[ "${toString wrapBinary}" = "1" ]] ; then
-      makeWrapper $binDir/${binaryName} $out/bin/${pname}
-    else
-      ln -s $binDir/${binaryName} $out/bin
-    fi
+      # Make application available in bin/
+      if [[ "${toString wrapBinary}" = "1" ]] ; then
+        makeWrapper $binDir/${binaryName} $out/bin/${pname}
+      else
+        ln -s $binDir/${binaryName} $out/bin
+      fi
     '';
 
     meta = {
       platforms = lib.platforms.darwin;
       mainProgram = binaryName;
       name = pname;
-      hydraPlatforms = [];
+      hydraPlatforms = [ ];
       sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     } // packageMeta;
-
-   }
+  }
 )
