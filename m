From: "Luke Worth" <luke.worth@bellroy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/20] refactor: inline extract-darwin-app
Date: Fri, 05 Jul 2024 01:09:42 +0000
Message-ID: <324701.patch.b4845df0771a@nixpkgs.nixlore.dev>
In-Reply-To: <324701@nixpkgs.nixlore.dev>
References: <324701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324701/commits/b4845df0771acd98e8cf321b09aa736634d50631
X-GitHub-Login: lrworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only used once, no need for the abstraction.
---
 .../browsers/chromium-bin/default.nix         | 31 +++++++---
 .../extract-darwin-app/default.nix            | 58 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 24 insertions(+), 66 deletions(-)
 delete mode 100644 pkgs/build-support/extract-darwin-app/default.nix

diff --git a/pkgs/applications/networking/browsers/chromium-bin/default.nix b/pkgs/applications/networking/browsers/chromium-bin/default.nix
index fccf8ec61c55..c3d31c99d184 100644
--- a/pkgs/applications/networking/browsers/chromium-bin/default.nix
+++ b/pkgs/applications/networking/browsers/chromium-bin/default.nix
@@ -1,8 +1,7 @@
 { lib
-, extractDarwinApp
 , fetchzip
 , stdenv
-,
+, makeWrapper
 }:
 let
   specs = {
@@ -22,10 +21,9 @@ let
     sha25 = "";
     version = "";
   };
-in
-extractDarwinApp rec {
   appName = "Chromium";
-  binaryName = appName;
+in
+stdenv.mkDerivation rec {
   pname = "chromium-bin";
   version = spec.version;
   src = fetchzip {
@@ -33,12 +31,31 @@ extractDarwinApp rec {
     sha256 = spec.sha256;
   };
 
-  packageMeta = {
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    appDir="$out/Applications/${appName}.app"
+    binDir="$appDir"/Contents/MacOS
+
+    mkdir -p $out/bin
+    # expects a .app folder in the source folder
+    mkdir $out/Applications
+    cp -r ${appName}.app/ $appDir
+
+    # Make application available in bin/
+    makeWrapper $binDir/${appName} $out/bin/${pname}
+  '';
+
+  meta = {
     description = "An open source web browser from Google";
-    platforms = builtins.attrNames specs;
     license = lib.licenses.bsd3;
+    platforms = builtins.attrNames specs;
+    mainProgram = appName;
     maintainers = with lib.maintainers; [
       michaelCTS
     ];
+    name = pname;
+    hydraPlatforms = [ ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 }
diff --git a/pkgs/build-support/extract-darwin-app/default.nix b/pkgs/build-support/extract-darwin-app/default.nix
deleted file mode 100644
index 7c65d951356c..000000000000
--- a/pkgs/build-support/extract-darwin-app/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{ lib
-, stdenv
-, makeWrapper
-}:
-
-/** A function to make a derivation from a darwin bundle
-  *
-  * It makes the assumption that the bundle passed to src is:
-  *  - an archive with a single folder: $appName.app
-  *
-  * Information about the bundles can be found:
-  * - https://en.wikipedia.org/wiki/Bundle_(macOS)
-  * - https://developer.apple.com/library/archive/documentation/CoreFoundation/Conceptual/CFBundles/BundleTypes/BundleTypes.html#//apple_ref/doc/uid/10000123i-CH101-SW19
-  * - https://en.wikipedia.org/wiki/Apple_Disk_Image
-  */
-{
-  /** ${appName}.app */
-  appName
-, /** Name of the file found in ${appName}.app/Contents/MacOS/${binaryName}
-    * to be executed
-    * TODO: detect this automatically from the .plist file?
-    */
-  binaryName
-, pname
-, version
-, /** a nix path or derivation to be used as mkDerivation.src */
-  src
-, /** The meta attribute passed to mkDerivation */
-  packageMeta ? { }
-}:
-stdenv.mkDerivation
-  # .dmg extracts have multiple folders
-  # the unpack phase requires only one folder
-{
-  inherit pname version src;
-  nativeBuildInputs = [ makeWrapper ];
-
-  installPhase = ''
-    appDir="$out/Applications/${appName}.app"
-    binDir="$appDir"/Contents/MacOS
-
-    mkdir -p $out/bin
-    # expects a .app folder in the source folder
-    mkdir $out/Applications
-    cp -r ${appName}.app/ $appDir
-
-    # Make application available in bin/
-    makeWrapper $binDir/${binaryName} $out/bin/${pname}
-  '';
-
-  meta = {
-    platforms = lib.platforms.darwin;
-    mainProgram = binaryName;
-    name = pname;
-    hydraPlatforms = [ ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-  } // packageMeta;
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 403634998765..a974ebfc7f2e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1148,7 +1148,6 @@ with pkgs;
 
   makePkgconfigItem = callPackage ../build-support/make-pkgconfigitem { };
 
-  extractDarwinApp = callPackage ../build-support/extract-darwin-app { };
   makeDarwinBundle = callPackage ../build-support/make-darwin-bundle { };
 
   makeAutostartItem = callPackage ../build-support/make-startupitem { };
