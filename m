From: "Rishabh5321" <40533251+Rishabh5321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fmt changes
Date: Wed, 02 Apr 2025 15:07:00 +0000
Message-ID: <395512.patch.048572186b67@nixpkgs.nixlore.dev>
In-Reply-To: <395512@nixpkgs.nixlore.dev>
References: <395512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395512/commits/048572186b674db718572cdb4e3fd2ed98dbc3dc
X-GitHub-Login: Rishabh5321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/better-control/package.nix | 75 ++++++++++++++--------
 1 file changed, 48 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/be/better-control/package.nix b/pkgs/by-name/be/better-control/package.nix
index 7be1c1ac8d00..d00ef6f42192 100644
--- a/pkgs/by-name/be/better-control/package.nix
+++ b/pkgs/by-name/be/better-control/package.nix
@@ -1,21 +1,22 @@
-{ lib
-, stdenv
-, fetchzip
-, gtk3
-, networkmanager
-, bluez
-, pipewire
-, brightnessctl
-, python3
-, power-profiles-daemon
-, gammastep
-, libpulseaudio
-, pulseaudio
-, pkg-config
-, wrapGAppsHook
-, makeWrapper
-, desktop-file-utils
-, python3Packages
+{
+  lib,
+  stdenv,
+  fetchzip,
+  gtk3,
+  networkmanager,
+  bluez,
+  pipewire,
+  brightnessctl,
+  python3,
+  power-profiles-daemon,
+  gammastep,
+  libpulseaudio,
+  pulseaudio,
+  pkg-config,
+  wrapGAppsHook4,
+  makeWrapper,
+  desktop-file-utils,
+  python3Packages,
 }:
 
 stdenv.mkDerivation rec {
@@ -48,7 +49,12 @@ stdenv.mkDerivation rec {
     pulseaudio
   ];
 
-  nativeBuildInputs = [ pkg-config wrapGAppsHook makeWrapper desktop-file-utils ];
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook4
+    makeWrapper
+    desktop-file-utils
+  ];
 
   dontBuild = true;
   sourceRoot = "source/";
@@ -78,13 +84,25 @@ stdenv.mkDerivation rec {
 
   postFixup = ''
     wrapProgram $out/bin/better-control \
-      --prefix PATH : ${lib.makeBinPath [
-        python3 brightnessctl networkmanager bluez pipewire power-profiles-daemon
-        gammastep libpulseaudio pulseaudio
-      ]} \
-      --prefix GI_TYPELIB_PATH : "${lib.makeSearchPath "lib/girepository-1.0" [
-        gtk3 python3Packages.pygobject3
-      ]}" \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          python3
+          brightnessctl
+          networkmanager
+          bluez
+          pipewire
+          power-profiles-daemon
+          gammastep
+          libpulseaudio
+          pulseaudio
+        ]
+      } \
+      --prefix GI_TYPELIB_PATH : "${
+        lib.makeSearchPath "lib/girepository-1.0" [
+          gtk3
+          python3Packages.pygobject3
+        ]
+      }" \
       --set PYTHONPATH "$PYTHONPATH:${python3Packages.pygobject3}/${python3.sitePackages}" \
       --set DBUS_SYSTEM_BUS_ADDRESS "unix:path=/run/dbus/system_bus_socket"
   '';
@@ -95,6 +113,9 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3Only;
     platforms = platforms.linux;
     mainProgram = "better-control";
-    maintainers = with maintainers; [ quantumvoid nekrooo ];
+    maintainers = with maintainers; [
+      quantumvoid
+      nekrooo
+    ];
   };
 }
