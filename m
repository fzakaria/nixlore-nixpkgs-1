From: "9R" <git@9-r.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gmpc: add missing desktop file
Date: Fri, 09 Feb 2024 22:30:43 +0000
Message-ID: <287596.patch.7fc18e007933@nixpkgs.nixlore.dev>
In-Reply-To: <287596@nixpkgs.nixlore.dev>
References: <287596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287596/commits/7fc18e00793354ba6a785b5d9cb8a562aadd3b26
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/gmpc/default.nix | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/gmpc/default.nix b/pkgs/applications/audio/gmpc/default.nix
index 33930dfb7d2d..b0340bbdb438 100644
--- a/pkgs/applications/audio/gmpc/default.nix
+++ b/pkgs/applications/audio/gmpc/default.nix
@@ -14,6 +14,8 @@
 , libunique
 , libSM
 , libICE
+, copyDesktopItems
+, makeDesktopItem
 , sqlite
 , hicolor-icon-theme
 , wrapGAppsHook
@@ -41,7 +43,16 @@ stdenv.mkDerivation rec {
     sha256 = "0b3bnxf98i5lhjyljvgxgx9xmb6p46cn3a9cccrng14nagri9556";
   };
 
-  nativeBuildInputs = [ pkg-config libtool intltool gob2 vala wrapGAppsHook ];
+  nativeBuildInputs = [
+    pkg-config
+    libtool
+    intltool
+    gob2
+    copyDesktopItems
+    vala
+    wrapGAppsHook
+  ];
+
   buildInputs = [
     glib
     gtk2
@@ -56,6 +67,17 @@ stdenv.mkDerivation rec {
     hicolor-icon-theme
   ];
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "gmpc";
+      exec = "gmpc";
+      icon = "gmpc";
+      comment = "GUI client for mpd.";
+      desktopName = "gmpc";
+      categories = [ "Audio" "AudioVideo" "GTK" ];
+    })
+  ];
+
   meta = with lib; {
     homepage = "https://gmpclient.org";
     description = "A GTK2 frontend for Music Player Daemon";
