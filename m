From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-vertical-canvas: 1.4.9 -> 1.4.10
Date: Fri, 15 Nov 2024 20:55:30 +0000
Message-ID: <356279.patch.0881b8ac56b1@nixpkgs.nixlore.dev>
In-Reply-To: <356279@nixpkgs.nixlore.dev>
References: <356279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356279/commits/0881b8ac56b1c97c00eb7a725df132a1e49b9f10
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/obs-vertical-canvas.nix           | 38 ++++++++++++-------
 1 file changed, 24 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas.nix b/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas.nix
index 86360a5ae05f..41f1b34f6daf 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas.nix
@@ -1,28 +1,35 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, curl
-, obs-studio
-, qtbase
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  curl,
+  obs-studio,
+  qtbase,
 }:
 
 stdenv.mkDerivation rec {
   pname = "obs-vertical-canvas";
-  version = "1.4.9";
+  version = "1.4.10";
 
   src = fetchFromGitHub {
     owner = "Aitum";
     repo = "obs-vertical-canvas";
     rev = version;
-    sha256 = "sha256-DFSwcN7XadHa1SGEHUdtRqPJMtS23y4dU4e/F8QmUUo=";
+    sha256 = "sha256-0XfJ8q8n2ANO0oDtLZhZjRunZ5S1EouQ6Ak/pxEQYOQ=";
   };
 
   nativeBuildInputs = [ cmake ];
-  buildInputs = [ curl obs-studio qtbase ];
+
+  buildInputs = [
+    curl
+    obs-studio
+    qtbase
+  ];
 
   cmakeFlags = [
     "-DBUILD_OUT_OF_TREE=On"
+    ''-DCMAKE_CXX_FLAGS="-Wno-error=deprecated-declarations"''
   ];
 
   dontWrapQtApps = true;
@@ -32,11 +39,14 @@ stdenv.mkDerivation rec {
     rm -rf $out/obs-plugins
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Plugin for OBS Studio to add vertical canvas";
     homepage = "https://github.com/Aitum/obs-vertical-canvas";
-    maintainers = with maintainers; [ flexiondotorg ];
-    license = licenses.gpl2Plus;
-    platforms = [ "x86_64-linux" "i686-linux" ];
+    maintainers = with lib.maintainers; [ flexiondotorg ];
+    license = lib.licenses.gpl2Plus;
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+    ];
   };
 }
