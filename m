From: "Philip Wilk" <p.wilk@student.reading.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] currently failing on webm-sys compilation
Date: Thu, 18 Jan 2024 23:33:57 +0000
Message-ID: <281906.patch.88a7ca95b67a@nixpkgs.nixlore.dev>
In-Reply-To: <281906@nixpkgs.nixlore.dev>
References: <281906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281906/commits/88a7ca95b67a81cb676c520894dc0dfb15eebeb8
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/remote/rustdesk/default.nix    | 34 +++++++++++++------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/networking/remote/rustdesk/default.nix b/pkgs/applications/networking/remote/rustdesk/default.nix
index 26811ac40e96..945257a73ba1 100644
--- a/pkgs/applications/networking/remote/rustdesk/default.nix
+++ b/pkgs/applications/networking/remote/rustdesk/default.nix
@@ -9,6 +9,7 @@
 , dbus
 , gdk-pixbuf
 , glib
+, glibc
 , gst_all_1
 , gtk3
 , libayatana-appindicator
@@ -21,7 +22,6 @@
 , libopus
 , libaom
 , libxkbcommon
-, libsciter
 , xdotool
 , pam
 , pango
@@ -31,6 +31,8 @@
 , darwin
 , alsa-lib
 , makeDesktopItem
+, flutter313
+, cmake
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -85,9 +87,22 @@ rustPlatform.buildRustPackage rec {
     pkg-config
     rustPlatform.bindgenHook
     wrapGAppsHook
+    cmake
   ];
 
-  buildFeatures = lib.optionals stdenv.isLinux [ "linux-pkg-config" ];
+  buildFeatures = lib.optionals stdenv.isLinux [
+    "linux-pkg-config"
+    "use_samplerate"
+    "use_rubato"
+    "use_dasp"
+    "default"
+    "hwcodec"
+    "mediacodec"
+    "linux_headless"
+    "virtual_display_driver"
+    "flutter"
+    "flutter_texture_render"
+  ];
 
   # Checks require an active X server
   doCheck = false;
@@ -97,8 +112,10 @@ rustPlatform.buildRustPackage rec {
     bzip2
     cairo
     dbus
+    flutter313
     gdk-pixbuf
     glib
+    glibc
     gst_all_1.gst-plugins-base
     gst_all_1.gstreamer
     gtk3
@@ -129,18 +146,13 @@ rustPlatform.buildRustPackage rec {
     alsa-lib
   ];
 
-  # Add static ui resources and libsciter to same folder as binary so that it
-  # can find them.
+  postPatch = ''
+    substituteInPlace Cargo.toml --replace ", \"staticlib\", \"rlib\"" ""
+  '';
+
   postInstall = ''
     mkdir -p $out/{share/src,lib/rustdesk}
 
-    # .so needs to be next to the executable
-    mv $out/bin/rustdesk $out/lib/rustdesk
-    ln -s ${libsciter}/lib/libsciter-gtk.so $out/lib/rustdesk
-
-    makeWrapper $out/lib/rustdesk/rustdesk $out/bin/rustdesk \
-      --chdir "$out/share"
-
     cp -a $src/src/ui $out/share/src
 
     install -Dm0644 $src/res/logo.svg $out/share/icons/hicolor/scalable/apps/rustdesk.svg
