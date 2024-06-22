From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: remove unused deps
Date: Sat, 22 Jun 2024 12:16:47 +0000
Message-ID: <321748.patch.6aff2d5bd46f@nixpkgs.nixlore.dev>
In-Reply-To: <321748@nixpkgs.nixlore.dev>
References: <321748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321748/commits/6aff2d5bd46f63e443a3f2736316c7d82c23cade
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 54329fe550c4..de1399ff3fca 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -12,7 +12,6 @@
 , intltool
 , jdupes
 , libdrm
-, libffi
 , libglvnd
 , libomxil-bellagio
 , libunwind
@@ -22,7 +21,6 @@
 , lm_sensors
 , meson
 , ninja
-, openssl
 , pkg-config
 , python3Packages
 , rust-bindgen
@@ -231,10 +229,8 @@ in stdenv.mkDerivation {
     elfutils
     expat
     glslang
-    libffi
     libglvnd
     libomxil-bellagio
-    libpthreadstubs
     libunwind
     libva-minimal
     libvdpau
@@ -244,14 +240,12 @@ in stdenv.mkDerivation {
     libXfixes
     libXrandr
     libxshmfence
-    libXt
-    libXvMC
+    libXxf86vm
     llvmPackages.clang
     llvmPackages.clang-unwrapped
     llvmPackages.libclc
     llvmPackages.libllvm
     lm_sensors
-    openssl
     python3Packages.python # for shebang
     spirv-llvm-translator
     udev
@@ -296,11 +290,7 @@ in stdenv.mkDerivation {
     buildPackages.mesa.driversdev
   ];
 
-  propagatedBuildInputs = with xorg; [
-    libXdamage
-    libXxf86vm
-    libdrm
-  ];
+  propagatedBuildInputs = [ libdrm ];
 
   doCheck = false;
 
