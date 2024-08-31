From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qdiskinfo: add desktop item
Date: Sat, 31 Aug 2024 00:40:16 +0000
Message-ID: <338509.patch.6713540b8c98@nixpkgs.nixlore.dev>
In-Reply-To: <338509@nixpkgs.nixlore.dev>
References: <338509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338509/commits/6713540b8c98e4824e575885959381a4e143884e
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qd/qdiskinfo/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/qd/qdiskinfo/package.nix b/pkgs/by-name/qd/qdiskinfo/package.nix
index 5105e6c30a1c..4f609fa8c951 100644
--- a/pkgs/by-name/qd/qdiskinfo/package.nix
+++ b/pkgs/by-name/qd/qdiskinfo/package.nix
@@ -5,6 +5,8 @@
   fetchFromGitHub,
   cmake,
   qt6,
+  makeDesktopItem,
+  copyDesktopItems,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -21,6 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     qt6.wrapQtAppsHook
+    copyDesktopItems
   ];
 
   buildInputs = [
@@ -35,10 +38,23 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = ''
+    install -Dm644 $src/dist/QDiskInfo.svg $out/share/icons/hicolor/scalable/apps/QDiskInfo.svg
+
     wrapProgram $out/bin/QDiskInfo \
       --suffix PATH : ${smartmontools}/bin
   '';
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "QDiskInfo";
+      exec = "QDiskInfo";
+      icon = "QDiskInfo";
+      comment = finalAttrs.meta.description;
+      desktopName = "QDiskInfo";
+      categories = [ "Utility" ];
+    })
+  ];
+
   meta = {
     description = "CrystalDiskInfo alternative for Linux";
     homepage = "https://github.com/edisionnano/QDiskInfo";
