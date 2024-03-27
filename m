From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] [mass-rebuild] mesa: reorder buildInputs
Date: Wed, 27 Mar 2024 20:14:15 +0000
Message-ID: <299572.patch.5dd3ca365cb4@nixpkgs.nixlore.dev>
In-Reply-To: <299572@nixpkgs.nixlore.dev>
References: <299572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299572/commits/5dd3ca365cb41ffa55466b01d67706665a6f460e
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it "globally" calls `xorg`.
---
 pkgs/development/libraries/mesa/default.nix | 27 +++++++++++----------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 2f009c7a6a28..782aede4e09d 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -284,23 +284,24 @@ self = stdenv.mkDerivation {
   buildInputs = with xorg; [
     expat
     glslang
-    llvmPackages.libllvm
+    libffi
     libglvnd
-    xorgproto
+    libvdpau
+    llvmPackages.libllvm
+    openssl
+    zstd
+  ] ++ (with xorg; [
     libX11
     libXext
-    libxcb
-    libXt
     libXfixes
-    libxshmfence
     libXrandr
-    libffi
-    libvdpau
+    libXt
     libXvMC
     libpthreadstubs
-    openssl
-    zstd
-  ] ++ lib.optionals withLibunwind [
+    libxcb
+    libxshmfence
+    xorgproto
+  ]) ++ lib.optionals withLibunwind [
     libunwind
   ] ++ [
     python3Packages.python # for shebang
@@ -311,8 +312,8 @@ self = stdenv.mkDerivation {
     elfutils
     libomxil-bellagio
     libva-minimal
-    udev
     lm_sensors
+    udev
   ] ++ lib.optionals enableOpenCL [
     llvmPackages.libclc
     llvmPackages.clang
@@ -357,10 +358,10 @@ self = stdenv.mkDerivation {
     wayland-scanner
   ];
 
-  propagatedBuildInputs = with xorg; [
+  propagatedBuildInputs = (with xorg; [
     libXdamage
     libXxf86vm
-  ] ++ lib.optionals withLibdrm [
+  ]) ++ lib.optionals withLibdrm [
     libdrm
   ] ++ lib.optionals stdenv.isDarwin [
     OpenGL
