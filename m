From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: expose xorg libraries
Date: Tue, 23 Apr 2024 00:01:54 +0000
Message-ID: <306132.patch.b0cbafe81f6d@nixpkgs.nixlore.dev>
In-Reply-To: <306132@nixpkgs.nixlore.dev>
References: <306132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306132/commits/b0cbafe81f6d82122597ec84f265fd129e7a7013
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/default.nix | 37 +++++++++++++--------
 1 file changed, 24 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 7568ec0de158..3ec7436b68b0 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -14,13 +14,24 @@
 , glslang
 , intltool
 , jdupes
+, libX11
+, libXdamage
+, libXext
+, libXfixes
+, libXrandr
+, libXt
+, libXvMC
+, libXxf86vm
 , libdrm
 , libffi
 , libglvnd
 , libomxil-bellagio
+, libpthreadstubs
 , libunwind
 , libva-minimal
 , libvdpau
+, libxcb
+, libxshmfence
 , llvmPackages
 , lm_sensors
 , meson
@@ -39,8 +50,9 @@
 , wayland
 , wayland-protocols
 , wayland-scanner
-, xorg
+, xorgproto
 , zstd
+# Boolean flags
 , withValgrind ?
   lib.meta.availableOn stdenv.hostPlatform valgrind-light
   && !valgrind-light.meta.broken
@@ -49,7 +61,7 @@
 , enableOSMesa ? stdenv.isLinux
 , enableOpenCL ? stdenv.isLinux && stdenv.isx86_64
 , enablePatentEncumberedCodecs ? true
-
+# Configurable options
 , galliumDrivers ?
   if stdenv.isLinux
   then [
@@ -276,27 +288,26 @@ self = stdenv.mkDerivation {
 
   strictDeps = true;
 
-  buildInputs = with xorg; [
+  buildInputs = [
     expat
     glslang
-    libffi
-    libglvnd
-    libvdpau
-    llvmPackages.libllvm
-    openssl
-    zstd
-  ] ++ (with xorg; [
     libX11
     libXext
     libXfixes
     libXrandr
     libXt
     libXvMC
+    libffi
+    libglvnd
     libpthreadstubs
+    libvdpau
     libxcb
     libxshmfence
+    llvmPackages.libllvm
+    openssl
     xorgproto
-  ]) ++ lib.optionals withLibunwind [
+    zstd
+  ] ++ lib.optionals withLibunwind [
     libunwind
   ] ++ [
     python3Packages.python # for shebang
@@ -354,10 +365,10 @@ self = stdenv.mkDerivation {
     wayland-scanner
   ];
 
-  propagatedBuildInputs = (with xorg; [
+  propagatedBuildInputs = [
     libXdamage
     libXxf86vm
-  ]) ++ lib.optionals withLibdrm [
+  ] ++ lib.optionals withLibdrm [
     libdrm
   ] ++ lib.optionals stdenv.isDarwin [
     OpenGL
