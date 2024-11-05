From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ytmdesktop: fix desktop file, removed unused stuff
Date: Tue, 05 Nov 2024 18:43:25 +0000
Message-ID: <353886.patch.0a1e4157ca9c@nixpkgs.nixlore.dev>
In-Reply-To: <353886@nixpkgs.nixlore.dev>
References: <353886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353886/commits/0a1e4157ca9c405631f7ad31a161a14c68483b32
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6e3d2497a2808d13c62c7b298b0695ca242e4845)
---
 pkgs/by-name/yt/ytmdesktop/package.nix | 30 +++++++++++++-------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/yt/ytmdesktop/package.nix b/pkgs/by-name/yt/ytmdesktop/package.nix
index 224b5f777b41..599f62347cd5 100644
--- a/pkgs/by-name/yt/ytmdesktop/package.nix
+++ b/pkgs/by-name/yt/ytmdesktop/package.nix
@@ -1,14 +1,12 @@
 {
   lib,
   asar,
-  binutils,
   commandLineArgs ? "",
   copyDesktopItems,
   electron_30,
   fetchurl,
   makeDesktopItem,
   makeWrapper,
-  nix-update-script,
   stdenv,
   zstd,
 }:
@@ -16,19 +14,21 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "ytmdesktop";
   version = "2.0.5";
 
-  desktopItem = makeDesktopItem {
-    desktopName = "Youtube Music Desktop App";
-    exec = "ytmdesktop";
-    icon = "ytmdesktop";
-    name = "ytmdesktop";
-    genericName = finalAttrs.meta.description;
-    mimeTypes = [ "x-scheme-handler/ytmd" ];
-    categories = [
-      "AudioVideo"
-      "Audio"
-    ];
-    startupNotify = true;
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      desktopName = "Youtube Music Desktop App";
+      exec = "ytmdesktop";
+      icon = "ytmdesktop";
+      name = "ytmdesktop";
+      genericName = finalAttrs.meta.description;
+      mimeTypes = [ "x-scheme-handler/ytmd" ];
+      categories = [
+        "AudioVideo"
+        "Audio"
+      ];
+      startupNotify = true;
+    })
+  ];
 
   nativeBuildInputs = [
     asar
