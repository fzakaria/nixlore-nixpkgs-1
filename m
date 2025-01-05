From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] suspicious-package: fetch from archives, use updater
Date: Sun, 05 Jan 2025 23:39:36 +0000
Message-ID: <371294.patch.a611d48de627@nixpkgs.nixlore.dev>
In-Reply-To: <371294@nixpkgs.nixlore.dev>
References: <371294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371294/commits/a611d48de62790a3770a2a2f9b3835eefcf60197
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/su/suspicious-package/package.nix | 24 ++++++++++---------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/su/suspicious-package/package.nix b/pkgs/by-name/su/suspicious-package/package.nix
index b757bccd6715..6fc2a7db735c 100644
--- a/pkgs/by-name/su/suspicious-package/package.nix
+++ b/pkgs/by-name/su/suspicious-package/package.nix
@@ -4,19 +4,15 @@
   stdenv,
   undmg,
   versionCheckHook,
+  mrs-update-script,
 }:
 
-let
-  snapshot = "20250820185748";
-in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "suspicious-package";
   version = "4.6";
 
   src = fetchurl {
-    # Use externally archived download URL because
-    # upstream does not provide stable URLs for versioned releases
-    url = "https://web.archive.org/web/${snapshot}/https://www.mothersruin.com/software/downloads/SuspiciousPackage.dmg";
+    url = "https://www.mothersruin.com/software/archives/SuspiciousPackage-${finalAttrs.version}.dmg";
     hash = "sha256-SJcXqQR/di3T8K3uNKv00QkLsmDGJNU9NQEIpDSqYJM=";
   };
 
@@ -27,9 +23,9 @@ stdenv.mkDerivation {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p "$out/Applications/Suspicious Package.app" $out/bin
-    cp -R . "$out/Applications/Suspicious Package.app"
-    ln -s "../Applications/Suspicious Package.app/Contents/SharedSupport/spkg" $out/bin
+    mkdir -p "$out/Applications/Suspicious Package.app" "$out/bin"
+    cp -R "." "$out/Applications/Suspicious Package.app"
+    ln -s "../Applications/Suspicious Package.app/Contents/SharedSupport/spkg" "$out/bin"
 
     runHook postInstall
   '';
@@ -41,6 +37,12 @@ stdenv.mkDerivation {
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
+  passthru.updateScript.command = [
+    (lib.getExe mrs-update-script)
+    "SuspiciousPackage"
+    ./package.nix
+  ];
+
   meta = {
     description = "Toolkit for analysing macOS packages";
     homepage = "https://www.mothersruin.com/software/SuspiciousPackage/";
@@ -50,4 +52,4 @@ stdenv.mkDerivation {
     platforms = lib.platforms.darwin;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
-}
+})
