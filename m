From: "Mach50" <64970593+mastermach50@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whatsie: Add desktop entry and install icons
Date: Wed, 12 Mar 2025 17:38:32 +0000
Message-ID: <389293.patch.529bc7342d20@nixpkgs.nixlore.dev>
In-Reply-To: <389293@nixpkgs.nixlore.dev>
References: <389293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389293/commits/529bc7342d2063030c1dc4d262fb1522d387960f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a264d75d5c08f068c473c9088998b705f2bd4f6d)
---
 pkgs/by-name/wh/whatsie/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/wh/whatsie/package.nix b/pkgs/by-name/wh/whatsie/package.nix
index 6034f7526c02..7c1b5cd6c95d 100644
--- a/pkgs/by-name/wh/whatsie/package.nix
+++ b/pkgs/by-name/wh/whatsie/package.nix
@@ -2,6 +2,8 @@
   fetchFromGitHub,
   lib,
   stdenv,
+  makeDesktopItem,
+  copyDesktopItems,
   libX11,
   libxcb,
   qt5,
@@ -20,6 +22,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/src";
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = finalAttrs.pname;
+      desktopName = "Whatsie";
+      icon = finalAttrs.pname;
+      exec = finalAttrs.pname;
+      comment = finalAttrs.meta.description;
+    })
+  ];
+
   buildInputs = [
     libX11
     libxcb
@@ -27,6 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
+    copyDesktopItems
     qt5.wrapQtAppsHook
     qt5.qmake
   ];
@@ -43,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     install -Dm755 whatsie -t $out/bin
+    install -Dm644 $src/snap/gui/icon.svg $out/share/icons/hicolor/scalable/apps/whatsie.svg
 
     runHook postInstall
   '';
