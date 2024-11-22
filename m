From: "Meghea Iulian" <iulian.meghea@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ludusavi: 0.25.0 -> 0.27.0
Date: Fri, 22 Nov 2024 06:47:30 +0000
Message-ID: <358080.patch.77bf718c5fd0@nixpkgs.nixlore.dev>
In-Reply-To: <358080@nixpkgs.nixlore.dev>
References: <358080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358080/commits/77bf718c5fd0328194e1607b8cf561722052403e
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/ludusavi/package.nix | 29 +++++++++++++++++++++-------
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/lu/ludusavi/package.nix b/pkgs/by-name/lu/ludusavi/package.nix
index 62a6ac58b7b4..28388860f544 100644
--- a/pkgs/by-name/lu/ludusavi/package.nix
+++ b/pkgs/by-name/lu/ludusavi/package.nix
@@ -19,20 +19,27 @@
 , wayland
 , zenity
 , libsForQt5
+, cairo
+, pango
+, atkmm
+, gdk-pixbuf
+, dbus-glib
+, gtk3
+, glib
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "ludusavi";
-  version = "0.25.0";
+  version = "0.27.0";
 
   src = fetchFromGitHub {
     owner = "mtkennerly";
     repo = "ludusavi";
     rev = "v${version}";
-    hash = "sha256-GjecssOc5xVni73uNRQ/GaZmIdM9r09I8GpPK+jwoAY=";
+    hash = "sha256-YMTM0UKDGUiFmwmQXVJe5hccu4A8dhm0OFxTKLUb1jo=";
   };
 
-  cargoHash = "sha256-9QaQjb7bdDl4NWKbV+dfu9BgFU8NO3CZEvKSXujMUtI=";
+  cargoHash = "sha256-1IqjoprKwupwJwXyGtMwB7guG3j98ayWmmigY0fY12s=";
 
   nativeBuildInputs = [
     cmake
@@ -48,16 +55,21 @@ rustPlatform.buildRustPackage rec {
     libXcursor
     libXrandr
     libXi
+    cairo
+    pango
+    atkmm
+    gdk-pixbuf
+    gtk3
   ];
 
   postInstall = ''
-    install -Dm644 assets/com.github.mtkennerly.ludusavi.metainfo.xml -t \
+    install -Dm644 assets/linux/com.mtkennerly.ludusavi.metainfo.xml -t \
       "$out/share/metainfo/"
     install -Dm644 assets/icon.png \
-      "$out/share/icons/hicolor/64x64/apps/ludusavi.png"
+      "$out/share/icons/hicolor/64x64/apps/com.mtkennerly.ludusavi.png"
     install -Dm644 assets/icon.svg \
-      "$out/share/icons/hicolor/scalable/apps/ludusavi.svg"
-    install -Dm644 "assets/ludusavi.desktop" -t "$out/share/applications/"
+      "$out/share/icons/hicolor/scalable/apps/com.mtkennerly.ludusavi.svg"
+    install -Dm644 "assets/linux/com.mtkennerly.ludusavi.desktop" -t "$out/share/applications/"
     install -Dm644 assets/MaterialIcons-Regular.ttf -t "$out/share/fonts/TTF/"
     install -Dm644 LICENSE -t "$out/share/licenses/ludusavi/"
   '' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
@@ -81,6 +93,9 @@ rustPlatform.buildRustPackage rec {
         libxkbcommon
         vulkan-loader
         wayland
+        gtk3
+        dbus-glib
+        glib
       ];
     in
     ''
