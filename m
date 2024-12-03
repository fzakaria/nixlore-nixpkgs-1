From: "marchenstar" <12461256+marchenstar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virt-manager: Add back gstreamer plugins
Date: Tue, 03 Dec 2024 07:24:18 +0000
Message-ID: <361355.patch.d216b20b39f5@nixpkgs.nixlore.dev>
In-Reply-To: <361355@nixpkgs.nixlore.dev>
References: <361355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361355/commits/d216b20b39f5adf66fda24354341753e58f33940
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add back gstreamer plugins to virt-manager buildInputs
for spice functionality. This was removed in commit
7c9fe1b04cd7f0b356d229f6d7d97acf40940ff8 and causes spice
display to fail on kde with an error, when GST_PLUGINS_PATH is not set.

Error connecting to graphical console:
Error opening SPICE console: Typelib file for namespace 'GstBase', version '1.0' not found

(cherry picked from commit fa6edb453d0c08131c60531e5d3f3c8078795861)
---
 .../virtualization/virt-manager/default.nix   | 30 +++++++++++--------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/virtualization/virt-manager/default.nix b/pkgs/applications/virtualization/virt-manager/default.nix
index 41097758f56f..59f64cc47c10 100644
--- a/pkgs/applications/virtualization/virt-manager/default.nix
+++ b/pkgs/applications/virtualization/virt-manager/default.nix
@@ -21,6 +21,7 @@
   xorriso,
   spiceSupport ? true,
   spice-gtk ? null,
+  gst_all_1 ? null,
 }:
 
 let
@@ -57,18 +58,23 @@ stdenv.mkDerivation rec {
     pkg-config
   ] ++ lib.optional stdenv.hostPlatform.isDarwin desktopToDarwinBundle;
 
-  buildInputs = [
-    python3
-    libvirt-glib
-    vte
-    dconf
-    gtk-vnc
-    adwaita-icon-theme
-    gsettings-desktop-schemas
-    libosinfo
-    gtksourceview4
-  ] ++ lib.optional spiceSupport spice-gtk;
-
+  buildInputs =
+    [
+      python3
+      libvirt-glib
+      vte
+      dconf
+      gtk-vnc
+      adwaita-icon-theme
+      gsettings-desktop-schemas
+      libosinfo
+      gtksourceview4
+    ]
+    ++ lib.optionals spiceSupport [
+      gst_all_1.gst-plugins-base
+      gst_all_1.gst-plugins-good
+      spice-gtk
+    ];
   preFixup = ''
     glib-compile-schemas $out/share/gsettings-schemas/${pname}-${version}/glib-2.0/schemas
 
