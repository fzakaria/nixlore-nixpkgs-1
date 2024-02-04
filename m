From: "GetPsyched" <priyanshu@getpsyched.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atlauncher: refactor icon and desktop item fetch
Date: Sun, 04 Feb 2024 22:28:09 +0000
Message-ID: <286380.patch.248f6447fdd8@nixpkgs.nixlore.dev>
In-Reply-To: <286380@nixpkgs.nixlore.dev>
References: <286380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286380/commits/248f6447fdd80a039d08ecc1211685e1b40a0ec5
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atlauncher/package.nix | 55 ++++++++++++--------------
 1 file changed, 26 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
index a4223aa3a096..a791f4a8c4e2 100644
--- a/pkgs/by-name/at/atlauncher/package.nix
+++ b/pkgs/by-name/at/atlauncher/package.nix
@@ -1,8 +1,7 @@
-{ copyDesktopItems
+{ fetchFromGitHub
 , fetchurl
 , jre
 , lib
-, makeDesktopItem
 , makeWrapper
 , stdenvNoCC
 
@@ -19,23 +18,30 @@
 , xorg
 }:
 
-stdenvNoCC.mkDerivation (finalAttrs: {
+let
   pname = "atlauncher";
   version = "3.4.36.9";
 
-  src = fetchurl {
-    url = "https://github.com/ATLauncher/ATLauncher/releases/download/v${finalAttrs.version}/ATLauncher-${finalAttrs.version}.jar";
-    hash = "sha256-2kO7CRkA3RlWcNqv2d5sJIaLPupUU0ox2wc3T16i7e8=";
-  };
-
-  env.ICON = fetchurl {
-    url = "https://atlauncher.com/assets/images/logo.svg";
-    hash = "sha256-XoqpsgLmkpa2SdjZvPkgg6BUJulIBIeu6mBsJJCixfo=";
-  };
+  srcs = [
+    (fetchFromGitHub {
+      owner = "ATLauncher";
+      repo = "ATLauncher";
+      rev = "v${version}";
+      hash = "sha256-L3mGjxeyDtt7m7V2o81I99nRuBrINsPg4CbWfFqtoB0=";
+    })
+    (fetchurl {
+      url = "https://github.com/ATLauncher/ATLauncher/releases/download/v${version}/ATLauncher-${version}.jar";
+      hash = "sha256-7l4D99rTOP+oyaa+O8GPGugr3Nv8EIt6EqK1L9ttFBA=";
+    })
+  ];
+in
+stdenvNoCC.mkDerivation {
+  inherit pname version;
 
+  src = builtins.elemAt srcs 1;
   dontUnpack = true;
 
-  nativeBuildInputs = [ copyDesktopItems makeWrapper ];
+  nativeBuildInputs = [ makeWrapper ];
 
   installPhase =
     let
@@ -52,8 +58,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     ''
       runHook preInstall
 
-      mkdir -p $out/bin $out/share/java
-      cp $src $out/share/java/ATLauncher.jar
+      install -D -m444 $src $out/share/java/ATLauncher.jar
 
       makeWrapper ${jre}/bin/java $out/bin/atlauncher \
         --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibraries}" \
@@ -61,24 +66,16 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         --add-flags "--working-dir \"\''${XDG_DATA_HOME:-\$HOME/.local/share}/ATLauncher\"" \
         --add-flags "--no-launcher-update"
 
-      mkdir -p $out/share/icons/hicolor/scalable/apps
-      cp $ICON $out/share/icons/hicolor/scalable/apps/atlauncher.svg
-
       runHook postInstall
     '';
 
-  desktopItems = [
-    (makeDesktopItem {
-      categories = [ "Game" ];
-      desktopName = "ATLauncher";
-      exec = "atlauncher";
-      icon = "atlauncher";
-      name = "atlauncher";
-    })
-  ];
+  postInstall = let packagingDir = "${builtins.elemAt srcs 0}/packaging/linux/_common"; in ''
+    install -D -m444 ${packagingDir}/atlauncher.svg $out/share/icons/hicolor/scalable/apps/atlauncher.svg
+    install -D -m444 ${packagingDir}/atlauncher.desktop $out/share/applications/atlauncher.desktop
+  '';
 
   meta = {
-    changelog = "https://github.com/ATLauncher/ATLauncher/blob/v${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/ATLauncher/ATLauncher/blob/v${version}/CHANGELOG.md";
     description = "Simple and easy to use Minecraft launcher which contains many different modpacks for you to choose from and play";
     downloadPage = "https://atlauncher.com/downloads";
     homepage = "https://atlauncher.com";
@@ -88,4 +85,4 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     platforms = lib.platforms.all;
     sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
   };
-})
+}
