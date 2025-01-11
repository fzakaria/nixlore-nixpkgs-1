From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xfce.tumbler: Add HEIF support
Date: Sat, 11 Jan 2025 12:14:54 +0000
Message-ID: <372912.patch.b320fc9b0c52@nixpkgs.nixlore.dev>
In-Reply-To: <372912@nixpkgs.nixlore.dev>
References: <372912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372912/commits/b320fc9b0c521d32a39a8b4dc736053ba0a066c5
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/core/tumbler/default.nix | 43 +++++++++++++--------
 1 file changed, 27 insertions(+), 16 deletions(-)

diff --git a/pkgs/desktops/xfce/core/tumbler/default.nix b/pkgs/desktops/xfce/core/tumbler/default.nix
index 98c94858be2b..764a093516d5 100644
--- a/pkgs/desktops/xfce/core/tumbler/default.nix
+++ b/pkgs/desktops/xfce/core/tumbler/default.nix
@@ -1,17 +1,19 @@
-{ lib
-, mkXfceDerivation
-, ffmpegthumbnailer
-, gdk-pixbuf
-, glib
-, freetype
-, libgepub
-, libgsf
-, libjxl
-, librsvg
-, poppler
-, gst_all_1
-, webp-pixbuf-loader
-, libxfce4util
+{
+  lib,
+  mkXfceDerivation,
+  ffmpegthumbnailer,
+  gdk-pixbuf,
+  glib,
+  freetype,
+  libgepub,
+  libgsf,
+  libheif,
+  libjxl,
+  librsvg,
+  poppler,
+  gst_all_1,
+  webp-pixbuf-loader,
+  libxfce4util,
 }:
 
 # TODO: add libopenraw
@@ -38,13 +40,22 @@ mkXfceDerivation {
   preFixup = ''
     gappsWrapperArgs+=(
       # Thumbnailers
-      --prefix XDG_DATA_DIRS : "${lib.makeSearchPath "share" [ libjxl librsvg webp-pixbuf-loader ]}"
+      --prefix XDG_DATA_DIRS : "${
+        lib.makeSearchPath "share" [
+          libheif.out
+          libjxl
+          librsvg
+          webp-pixbuf-loader
+        ]
+      }"
+      # For heif-thumbnailer in heif.thumbnailer
+      --prefix PATH : "${lib.makeBinPath [ libheif ]}"
     )
   '';
 
   # WrapGAppsHook won't touch this binary automatically, so we wrap manually.
   postFixup = ''
-    wrapProgram $out/lib/tumbler-1/tumblerd "''${gappsWrapperArgs[@]}"
+    wrapGApp $out/lib/tumbler-1/tumblerd
   '';
 
   meta = with lib; {
