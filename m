From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] prismlauncher: use top level X11 packages
Date: Wed, 08 May 2024 10:39:42 +0000
Message-ID: <310073.patch.697d24d5de38@nixpkgs.nixlore.dev>
In-Reply-To: <310073@nixpkgs.nixlore.dev>
References: <310073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310073/commits/697d24d5de386b27ca0214519788cbe28ad6e945
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/pr/prismlauncher/package.nix | 29 +++++++++++++----------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/pr/prismlauncher/package.nix b/pkgs/by-name/pr/prismlauncher/package.nix
index b74fce498767..b58622271b6e 100644
--- a/pkgs/by-name/pr/prismlauncher/package.nix
+++ b/pkgs/by-name/pr/prismlauncher/package.nix
@@ -1,18 +1,20 @@
 {
-  lib,
-  stdenv,
-  symlinkJoin,
-  prismlauncher-unwrapped,
   addDriverRunpath,
   alsa-lib,
   flite,
   gamemode,
   glfw3-minecraft,
-  jdk8,
   jdk17,
   jdk21,
+  jdk8,
   kdePackages,
+  lib,
   libGL,
+  libX11,
+  libXcursor,
+  libXext,
+  libXrandr,
+  libXxf86vm,
   libjack2,
   libpulseaudio,
   libusb1,
@@ -20,9 +22,12 @@
   openal,
   pciutils,
   pipewire,
+  prismlauncher-unwrapped,
+  stdenv,
+  symlinkJoin,
   udev,
   vulkan-loader,
-  xorg,
+  xrandr,
 
   additionalLibs ? [ ],
   additionalPrograms ? [ ],
@@ -86,11 +91,11 @@ symlinkJoin {
 
           ## glfw
           libGL
-          xorg.libX11
-          xorg.libXext
-          xorg.libXcursor
-          xorg.libXrandr
-          xorg.libXxf86vm
+          libX11
+          libXcursor
+          libXext
+          libXrandr
+          libXxf86vm
 
           udev # oshi
 
@@ -104,7 +109,7 @@ symlinkJoin {
       runtimePrograms = [
         mesa-demos
         pciutils # need lspci
-        xorg.xrandr # needed for LWJGL [2.9.2, 3) https://github.com/LWJGL/lwjgl/issues/128
+        xrandr # needed for LWJGL [2.9.2, 3) https://github.com/LWJGL/lwjgl/issues/128
       ] ++ additionalPrograms;
 
     in
