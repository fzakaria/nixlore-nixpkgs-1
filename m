From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] epapirus-icon-theme: drop
Date: Sun, 15 Jun 2025 15:38:13 +0000
Message-ID: <417002.patch.6741a7d5256d@nixpkgs.nixlore.dev>
In-Reply-To: <417002@nixpkgs.nixlore.dev>
References: <417002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417002/commits/6741a7d5256d7e8177e8a6679a752b97fdc82588
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/papirus-icon-theme/default.nix | 7 +------
 pkgs/top-level/aliases.nix                     | 1 +
 pkgs/top-level/all-packages.nix                | 3 ---
 3 files changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/data/icons/papirus-icon-theme/default.nix b/pkgs/data/icons/papirus-icon-theme/default.nix
index 73103d19964b..54632e1b4bd8 100644
--- a/pkgs/data/icons/papirus-icon-theme/default.nix
+++ b/pkgs/data/icons/papirus-icon-theme/default.nix
@@ -4,11 +4,9 @@
   fetchFromGitHub,
   gtk3,
   breeze-icons,
-  elementary-icon-theme,
   hicolor-icon-theme,
   papirus-folders,
   color ? null,
-  withElementary ? false,
   gitUpdater,
 }:
 
@@ -32,9 +30,6 @@ stdenvNoCC.mkDerivation rec {
     [
       breeze-icons
       hicolor-icon-theme
-    ]
-    ++ lib.optional withElementary [
-      elementary-icon-theme
     ];
 
   dontDropIconThemeCache = true;
@@ -43,7 +38,7 @@ stdenvNoCC.mkDerivation rec {
     runHook preInstall
 
     mkdir -p $out/share/icons
-    mv ${lib.optionalString withElementary "{,e}"}Papirus* $out/share/icons
+    mv Papirus* $out/share/icons
 
     for theme in $out/share/icons/*; do
       ${lib.optionalString (
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index eee5469f6913..c02a19f71bf1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -617,6 +617,7 @@ mapAliases {
   EmptyEpsilon = empty-epsilon; # Added 2024-07-14
   enyo-doom = enyo-launcher; # Added 2022-09-09
   eolie = throw "'eolie' has been removed due to being unmaintained"; # Added 2025-04-15
+  epapirus-icon-theme = throw "'epapirus-icon-theme' has been removed because 'papirus-icon-theme' no longer supports building with elementaryOS icon support"; # Added 2025-06-15
   epdfview = throw "'epdfview' has been removed due to lack of maintenance upstream. Consider using 'qpdfview' instead"; # Added 2024-10-19
   ephemeral = throw "'ephemeral' has been archived upstream since 2022-04-02"; # added 2025-04-12
   epoxy = throw "'epoxy' has been renamed to/replaced by 'libepoxy'"; # Converted to throw 2024-10-17
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1f588d01d107..8ad12cffccf3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11612,8 +11612,6 @@ with pkgs;
 
   documentation-highlighter = callPackage ../misc/documentation-highlighter { };
 
-  epapirus-icon-theme = papirus-icon-theme.override { withElementary = true; };
-
   moeli = eduli;
 
   emojione = callPackage ../data/fonts/emojione {
@@ -11748,7 +11746,6 @@ with pkgs;
   openmoji-black = callPackage ../data/fonts/openmoji { fontFormats = [ "glyf" ]; };
 
   papirus-icon-theme = callPackage ../data/icons/papirus-icon-theme {
-    inherit (pantheon) elementary-icon-theme;
     inherit (plasma5Packages) breeze-icons;
   };
 
