From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gnome-clocks: remove unnecessary sound theme
Date: Thu, 04 Jul 2024 06:22:27 +0000
Message-ID: <324495.patch.1f9ac8af5891@nixpkgs.nixlore.dev>
In-Reply-To: <324495@nixpkgs.nixlore.dev>
References: <324495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324495/commits/1f9ac8af5891f95102a4e5cdc91b1d1bf9e96b90
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

plays a hardcoded ogg file now
---
 pkgs/desktops/gnome/apps/gnome-clocks/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/desktops/gnome/apps/gnome-clocks/default.nix b/pkgs/desktops/gnome/apps/gnome-clocks/default.nix
index 9332e8516189..6a9eb730ec41 100644
--- a/pkgs/desktops/gnome/apps/gnome-clocks/default.nix
+++ b/pkgs/desktops/gnome/apps/gnome-clocks/default.nix
@@ -13,7 +13,6 @@
   libxml2,
   gtk4,
   glib,
-  sound-theme-freedesktop,
   gsettings-desktop-schemas,
   gnome-desktop,
   geocode-glib_2,
@@ -65,13 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
       gst-plugins-good
     ]);
 
-  preFixup = ''
-    gappsWrapperArgs+=(
-      # Fallback sound theme
-      --prefix XDG_DATA_DIRS : "${sound-theme-freedesktop}/share"
-    )
-  '';
-
   doCheck = true;
 
   passthru = {
