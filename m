From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gnome-clocks: add missing gstreamer dependency
Date: Sat, 06 Jul 2024 12:43:03 +0000
Message-ID: <325034.patch.691815964b26@nixpkgs.nixlore.dev>
In-Reply-To: <325034@nixpkgs.nixlore.dev>
References: <325034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325034/commits/691815964b2691bd33d6c1dabd355a314dced535
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

needed for alarms

(cherry picked from commit b0f1cfaf46513d3b255d920faf828b4f4c4d75b7)
---
 .../gnome/apps/gnome-clocks/default.nix       | 30 ++++++++++++-------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/pkgs/desktops/gnome/apps/gnome-clocks/default.nix b/pkgs/desktops/gnome/apps/gnome-clocks/default.nix
index ae7a6fb5091a..9332e8516189 100644
--- a/pkgs/desktops/gnome/apps/gnome-clocks/default.nix
+++ b/pkgs/desktops/gnome/apps/gnome-clocks/default.nix
@@ -20,6 +20,7 @@
   gnome,
   gdk-pixbuf,
   geoclue2,
+  gst_all_1,
   libgweather,
   libadwaita,
 }:
@@ -45,17 +46,24 @@ stdenv.mkDerivation (finalAttrs: {
     libxml2
   ];
 
-  buildInputs = [
-    gtk4
-    glib
-    gsettings-desktop-schemas
-    gdk-pixbuf
-    gnome-desktop
-    geocode-glib_2
-    geoclue2
-    libgweather
-    libadwaita
-  ];
+  buildInputs =
+    [
+      gtk4
+      glib
+      gsettings-desktop-schemas
+      gdk-pixbuf
+      gnome-desktop
+      geocode-glib_2
+      geoclue2
+      libgweather
+      libadwaita
+    ]
+    ++ (with gst_all_1; [
+      # GStreamer plugins needed for Alarms
+      gstreamer
+      gst-plugins-base
+      gst-plugins-good
+    ]);
 
   preFixup = ''
     gappsWrapperArgs+=(
