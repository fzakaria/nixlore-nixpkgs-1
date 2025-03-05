From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] turbovnc: build with mesa-gl-headers
Date: Wed, 05 Mar 2025 13:35:48 +0000
Message-ID: <387292.patch.167c53946b52@nixpkgs.nixlore.dev>
In-Reply-To: <387292@nixpkgs.nixlore.dev>
References: <387292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387292/commits/167c53946b521f38c0be2598803a6afd88fe815f
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/turbovnc/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/admin/turbovnc/default.nix b/pkgs/tools/admin/turbovnc/default.nix
index c78086181e18..589ebbcdc279 100644
--- a/pkgs/tools/admin/turbovnc/default.nix
+++ b/pkgs/tools/admin/turbovnc/default.nix
@@ -7,11 +7,13 @@
   # Dependencies
   bzip2,
   cmake,
+  dri-pkgconfig-stub,
   freetype,
   libGL,
+  libgbm,
   libjpeg_turbo,
   makeWrapper,
-  mesa, # for built-in 3D software rendering using swrast
+  mesa-gl-headers, # for built-in 3D software rendering using swrast
   openjdk, # for the client with Java GUI
   openjdk_headless, # for the server
   openssh,
@@ -62,8 +64,10 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs =
     [
       bzip2
+      dri-pkgconfig-stub
       freetype
       libGL # for -DTVNC_SYSTEMX11=1
+      libgbm
       libjpeg_turbo
       openssl
       pam
@@ -80,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
       libXfont2 # for -DTVNC_SYSTEMX11=1
       libxkbfile # for -DTVNC_SYSTEMX11=1
       libXi
-      mesa # for -DTVNC_SYSTEMX11=1
+      mesa-gl-headers # for -DTVNC_SYSTEMX11=1
       pixman # for -DTVNC_SYSTEMX11=1
       xorgproto
       xtrans # for -DTVNC_SYSTEMX11=1
@@ -97,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
     # to the swrast dri driver in Mesa.
     # Can also be given at runtime to its `Xvnc` as:
     #   -dridir /nix/store/...-mesa-20.1.10-drivers/lib/dri/
-    "-DXORG_DRI_DRIVER_PATH=${mesa.driverLink}/lib/dri"
+    "-DXORG_DRI_DRIVER_PATH=${libGL.driverLink}/lib/dri"
     # The build system doesn't find these files automatically.
     "-DTJPEG_JAR=${libjpeg_turbo.out}/share/java/turbojpeg.jar"
     "-DTJPEG_JNILIBRARY=${libjpeg_turbo.out}/lib/libturbojpeg.so"
