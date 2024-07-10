From: "AveryanAlex" <alex@averyan.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cassette: reformat
Date: Wed, 10 Jul 2024 23:31:02 +0000
Message-ID: <326213.patch.6bbd9f5625ee@nixpkgs.nixlore.dev>
In-Reply-To: <326213@nixpkgs.nixlore.dev>
References: <326213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326213/commits/6bbd9f5625ee00dc3d49748cd17f3ac2d6ade38d
X-GitHub-Login: AveryanAlex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cassette/package.nix | 46 ++++++++++++++--------------
 1 file changed, 23 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/ca/cassette/package.nix b/pkgs/by-name/ca/cassette/package.nix
index 49b5a07a9ab2..d434dec4c626 100644
--- a/pkgs/by-name/ca/cassette/package.nix
+++ b/pkgs/by-name/ca/cassette/package.nix
@@ -1,23 +1,23 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, blueprint-compiler
+, desktop-file-utils
 , meson
 , ninja
-, vala
 , pkg-config
-, blueprint-compiler
-, desktop-file-utils
+, vala
 , wrapGAppsHook4
+, glib-networking
+, gst_all_1
 , gtk4
-, libadwaita
-, libsoup_3
 , json-glib
-, sqlite
+, libadwaita
 , libgee
+, libsoup_3
 , libxml2
-, gst_all_1
+, sqlite
 , webkitgtk_6_0
-, glib-networking
 }:
 
 stdenv.mkDerivation rec {
@@ -32,37 +32,37 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
+    blueprint-compiler
+    desktop-file-utils
     meson
     ninja
-    vala
     pkg-config
-    blueprint-compiler
-    desktop-file-utils
+    vala
     wrapGAppsHook4
   ];
 
   buildInputs = [
+    glib-networking
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gstreamer
     gtk4
-    libadwaita
-    libsoup_3
     json-glib
-    sqlite
+    libadwaita
     libgee
+    libsoup_3
     libxml2
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
+    sqlite
     webkitgtk_6_0
-    glib-networking
   ];
 
-  meta = with lib; {
+  meta = {
     description = "GTK4/Adwaita application that allows you to use Yandex Music service on Linux operating systems";
     homepage = "https://github.com/Rirusha/Cassette";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ averyanalex ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ averyanalex ];
+    platforms = lib.platforms.linux;
     mainProgram = "cassette";
   };
 }
