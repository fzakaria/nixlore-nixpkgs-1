From: "countingbeeps" <gamedungeon@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zap: add .desktop
Date: Mon, 11 Nov 2024 21:23:10 +0000
Message-ID: <355282.patch.63c3362dc1ff@nixpkgs.nixlore.dev>
In-Reply-To: <355282@nixpkgs.nixlore.dev>
References: <355282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355282/commits/63c3362dc1ff149e683f298fa69f9f71dd82d727
X-GitHub-Login: GameDungeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zap/package.nix | 38 ++++++++++++++++++++++++++++++---
 1 file changed, 35 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/za/zap/package.nix b/pkgs/by-name/za/zap/package.nix
index e0ceade91f5a..00e0431f6557 100644
--- a/pkgs/by-name/za/zap/package.nix
+++ b/pkgs/by-name/za/zap/package.nix
@@ -1,4 +1,12 @@
-{ lib, stdenv, fetchurl, jre, runtimeShell }:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  jre,
+  makeDesktopItem,
+  copyDesktopItems,
+  runtimeShell,
+}:
 
 stdenv.mkDerivation rec {
   pname = "zap";
@@ -8,15 +16,34 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-ZBDhlrqrRYqSBOKar7V0X8oAOipsA4byxuXAS2diH6c=";
   };
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "zap";
+      exec = "zap";
+      icon = "zap";
+      desktopName = "Zed Attack Proxy";
+      categories = [
+        "Development"
+        "Security"
+        "System"
+      ];
+    })
+  ];
+
   buildInputs = [ jre ];
 
+  nativeBuildInputs = [ copyDesktopItems ];
+
   # From https://github.com/zaproxy/zaproxy/blob/master/zap/src/main/java/org/parosproxy/paros/Constant.java
   version_tag = "20012000";
 
   # Copying config and adding version tag before first use to avoid permission
   # issues if zap tries to copy config on it's own.
   installPhase = ''
-    mkdir -p "$out/bin" "$out/share"
+    runHook preInstall
+
+    mkdir -p $out/{bin,share}
+
     cp -pR . "$out/share/${pname}/"
 
     cat >> "$out/bin/${pname}" << EOF
@@ -33,12 +60,17 @@ stdenv.mkDerivation rec {
     EOF
 
     chmod u+x  "$out/bin/${pname}"
+
+    runHook postInstall
   '';
 
   meta = with lib; {
     homepage = "https://www.zaproxy.org/";
     description = "Java application for web penetration testing";
-    maintainers = with maintainers; [ mog rafael ];
+    maintainers = with maintainers; [
+      mog
+      rafael
+    ];
     platforms = platforms.linux;
     license = licenses.asl20;
     mainProgram = "zap";
