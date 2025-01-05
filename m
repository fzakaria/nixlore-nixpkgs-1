From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] apparency: fetch from archives, use updater
Date: Sun, 05 Jan 2025 23:39:35 +0000
Message-ID: <371294.patch.09d3826cc555@nixpkgs.nixlore.dev>
In-Reply-To: <371294@nixpkgs.nixlore.dev>
References: <371294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371294/commits/09d3826cc5557064895a75442c039abec890c604
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apparency/package.nix | 32 ++++++++++++++++++---------
 1 file changed, 21 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ap/apparency/package.nix b/pkgs/by-name/ap/apparency/package.nix
index 969315160524..5b5ff7e7acb9 100644
--- a/pkgs/by-name/ap/apparency/package.nix
+++ b/pkgs/by-name/ap/apparency/package.nix
@@ -3,19 +3,16 @@
   fetchurl,
   stdenv,
   undmg,
+  versionCheckHook,
+  mrs-update-script,
 }:
 
-let
-  snapshot = "20250820092243";
-in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "apparency";
   version = "2.3";
 
   src = fetchurl {
-    # Use externally archived download URL because
-    # upstream does not provide stable URLs for versioned releases
-    url = "https://web.archive.org/web/${snapshot}/https://www.mothersruin.com/software/downloads/Apparency.dmg";
+    url = "https://www.mothersruin.com/software/archives/Apparency-${finalAttrs.version}.dmg";
     hash = "sha256-QaP7Ll5ZK0QVHPFzDPmV8rd0XmY3Ie0VPBDXJEDMECU=";
   };
 
@@ -26,13 +23,26 @@ stdenv.mkDerivation {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/Applications/Apparency.app $out/bin
-    cp -R . $out/Applications/Apparency.app
-    ln -s ../Applications/Apparency.app/Contents/MacOS/appy $out/bin
+    mkdir -p "$out/Applications/Apparency.app" "$out/bin"
+    cp -R "." "$out/Applications/Apparency.app"
+    ln -s "../Applications/Apparency.app/Contents/MacOS/appy" "$out/bin"
 
     runHook postInstall
   '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript.command = [
+    (lib.getExe mrs-update-script)
+    "Apparency"
+    ./package.nix
+  ];
+
   meta = {
     description = "Toolkit for analysing macOS applications";
     homepage = "https://www.mothersruin.com/software/Apparency/";
@@ -42,4 +52,4 @@ stdenv.mkDerivation {
     platforms = lib.platforms.darwin;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
-}
+})
