From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xfce.ristretto: enable JXL and WebP support
Date: Sun, 08 Sep 2024 09:01:04 +0000
Message-ID: <340472.patch.e2210d169c01@nixpkgs.nixlore.dev>
In-Reply-To: <340472@nixpkgs.nixlore.dev>
References: <340472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340472/commits/e2210d169c014c94700a677146627328e3111837
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xfce/applications/ristretto/default.nix      | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/desktops/xfce/applications/ristretto/default.nix b/pkgs/desktops/xfce/applications/ristretto/default.nix
index 93941346dcc7..0a6a622e777c 100644
--- a/pkgs/desktops/xfce/applications/ristretto/default.nix
+++ b/pkgs/desktops/xfce/applications/ristretto/default.nix
@@ -2,9 +2,13 @@
 , mkXfceDerivation
 , gtk3
 , glib
+, gnome
 , libexif
+, libjxl
+, librsvg
 , libxfce4ui
 , libxfce4util
+, webp-pixbuf-loader
 , xfconf
 }:
 
@@ -27,6 +31,18 @@ mkXfceDerivation {
 
   env.NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
 
+  postInstall = ''
+    # Pull in JXL and WebP support for ristretto.
+    # In postInstall to run before gappsWrapperArgsHook.
+    export GDK_PIXBUF_MODULE_FILE="${gnome._gdkPixbufCacheBuilder_DO_NOT_USE {
+      extraLoaders = [
+        libjxl
+        librsvg
+        webp-pixbuf-loader
+      ];
+    }}"
+  '';
+
   meta = with lib; {
     description = "Fast and lightweight picture-viewer for the Xfce desktop environment";
     mainProgram = "ristretto";
