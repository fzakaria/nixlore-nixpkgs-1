From: "body20002" <body20002.test@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] xdg-desktop-portal-termfilechooser: format
Date: Fri, 10 Jan 2025 01:15:13 +0000
Message-ID: <372528.patch.b6675967696c@nixpkgs.nixlore.dev>
In-Reply-To: <372528@nixpkgs.nixlore.dev>
References: <372528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372528/commits/b6675967696c959e4ea1991a0b696ecede56e423
X-GitHub-Login: body20002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 49 ++++++++++---------
 1 file changed, 26 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix
index ca51d0a81b05..8e31c8ed25e8 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix
@@ -1,32 +1,37 @@
-{ stdenv
-, fetchgit
-, lib
-, xdg-desktop-portal
-, ninja
-, meson
-, pkg-config
-, inih
-, systemd
-, scdoc
-, pipewire
-, wayland
-, wayland-protocols
-, libgbm
-, wayland-scanner
-,
+{
+  stdenv,
+  fetchgit,
+  lib,
+  xdg-desktop-portal,
+  ninja,
+  meson,
+  pkg-config,
+  inih,
+  systemd,
+  scdoc,
+  pipewire,
+  wayland,
+  wayland-protocols,
+  libgbm,
+  wayland-scanner,
 }:
 stdenv.mkDerivation {
   pname = "xdg-desktop-portal-termfilechooser";
   version = "0.4.0";
 
   src = fetchgit {
-    url =
-      "https://github.com/boydaihungst/xdg-desktop-portal-termfilechooser.git";
+    url = "https://github.com/boydaihungst/xdg-desktop-portal-termfilechooser.git";
     rev = "a0b20c06e3d45cf57218c03fce1111671a617312";
     hash = "sha256-MOS2dS2PeH5O0FKxZfcJUAmCViOngXHZCyjRmwAqzqE=";
   };
 
-  nativeBuildInputs = [ meson ninja pkg-config scdoc wayland-scanner ];
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    scdoc
+    wayland-scanner
+  ];
 
   buildInputs = [
     xdg-desktop-portal
@@ -41,10 +46,8 @@ stdenv.mkDerivation {
   mesonFlags = [ "-Dsd-bus-provider=libsystemd" ];
 
   meta = with lib; {
-    description =
-      "xdg-desktop-portal backend for choosing files with your favorite file chooser";
-    homepage =
-      "https://github.com/boydaihungst/xdg-desktop-portal-termfilechooser";
+    description = "xdg-desktop-portal backend for choosing files with your favorite file chooser";
+    homepage = "https://github.com/boydaihungst/xdg-desktop-portal-termfilechooser";
     license = licenses.mit;
     platforms = platforms.linux;
     maintainers = with lib.maintainers; [ body20002 ];
