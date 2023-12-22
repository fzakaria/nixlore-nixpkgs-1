From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] androidsdk_9_0: Only check license on drvPath/outPath
Date: Fri, 22 Dec 2023 19:44:44 +0000
Message-ID: <276120.patch.c7ca9df28eea@nixpkgs.nixlore.dev>
In-Reply-To: <276120@nixpkgs.nixlore.dev>
References: <276120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276120/commits/c7ca9df28eeac231e35ed3aff48889397ffc87a8
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes the top-level attribute itself evaluate, allowing querying of metadata and
co.
---
 .../mobile/androidenv/cmdline-tools.nix       |  8 +++--
 .../androidenv/compose-android-packages.nix   | 31 ++++++++++---------
 2 files changed, 22 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/cmdline-tools.nix b/pkgs/development/mobile/androidenv/cmdline-tools.nix
index 11ad37453f2a..820fc164342f 100644
--- a/pkgs/development/mobile/androidenv/cmdline-tools.nix
+++ b/pkgs/development/mobile/androidenv/cmdline-tools.nix
@@ -1,6 +1,8 @@
-{deployAndroidPackage, lib, package, autoPatchelfHook, makeWrapper, os, pkgs, pkgsi686Linux, stdenv, postInstall}:
+{deployAndroidPackage, lib, package, autoPatchelfHook, makeWrapper, os, pkgs, pkgsi686Linux, stdenv, postInstall, licenseCheck}:
 
-deployAndroidPackage {
+# This will check the license only when evaluating drvPath or outPath
+lib.extendDerivation licenseCheck {}
+(deployAndroidPackage {
   name = "androidsdk";
   inherit package os;
   nativeBuildInputs = [ makeWrapper ]
@@ -36,4 +38,4 @@ deployAndroidPackage {
   '';
 
   meta.license = lib.licenses.unfree;
-}
+})
diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
index 8d3f7f6e20df..17cffb9308bd 100644
--- a/pkgs/development/mobile/androidenv/compose-android-packages.nix
+++ b/pkgs/development/mobile/androidenv/compose-android-packages.nix
@@ -317,20 +317,23 @@ rec {
   cmdline-tools-package = check-version packages "cmdline-tools" cmdLineToolsVersion;
 
   # This derivation deploys the tools package and symlinks all the desired
-  # plugins that we want to use. If the license isn't accepted, prints all the licenses
-  # requested and throws.
-  androidsdk = if !licenseAccepted then throw ''
-    ${builtins.concatStringsSep "\n\n" (mkLicenseTexts licenseNames)}
-
-    You must accept the following licenses:
-    ${lib.concatMapStringsSep "\n" (str: "  - ${str}") licenseNames}
-
-    a)
-      by setting nixpkgs config option 'android_sdk.accept_license = true;'.
-    b)
-      by an environment variable for a single invocation of the nix tools.
-        $ export NIXPKGS_ACCEPT_ANDROID_SDK_LICENSE=1
-  '' else callPackage ./cmdline-tools.nix {
+  # plugins that we want to use.
+  androidsdk = callPackage ./cmdline-tools.nix {
+    licenseCheck =
+      # If the license isn't accepted, prints all the licenses requested and throws.
+      if !licenseAccepted then throw ''
+        ${builtins.concatStringsSep "\n\n" (mkLicenseTexts licenseNames)}
+
+        You must accept the following licenses:
+        ${lib.concatMapStringsSep "\n" (str: "  - ${str}") licenseNames}
+
+        a)
+          by setting nixpkgs config option 'android_sdk.accept_license = true;'.
+        b)
+          by an environment variable for a single invocation of the nix tools.
+            $ export NIXPKGS_ACCEPT_ANDROID_SDK_LICENSE=1
+      '' else true;
+
     inherit deployAndroidPackage os;
 
     package = cmdline-tools-package;
