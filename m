From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libavif: 1.1.1 -> 1.2.1, add libxml2, run tests
Date: Fri, 04 Apr 2025 10:41:07 +0000
Message-ID: <395997.patch.27b5da7290de@nixpkgs.nixlore.dev>
In-Reply-To: <395997@nixpkgs.nixlore.dev>
References: <395997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395997/commits/27b5da7290de9a23ce904183ae131884770863f1
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libavif/package.nix | 52 +++++++++++++++++++++++------
 1 file changed, 42 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/li/libavif/package.nix b/pkgs/by-name/li/libavif/package.nix
index ab244bcc28ba..b6855d280c1d 100644
--- a/pkgs/by-name/li/libavif/package.nix
+++ b/pkgs/by-name/li/libavif/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   libaom,
   cmake,
   pkg-config,
@@ -9,38 +10,70 @@
   libpng,
   libjpeg,
   libwebp,
+  libxml2,
   dav1d,
   libyuv,
   gdk-pixbuf,
   makeWrapper,
+  gtest,
 }:
 
 let
   gdkPixbufModuleDir = "${placeholder "out"}/${gdk-pixbuf.moduleDir}";
   gdkPixbufModuleFile = "${placeholder "out"}/${gdk-pixbuf.binaryDir}/avif-loaders.cache";
+
+  libargparse = fetchFromGitHub {
+    owner = "kmurray";
+    repo = "libargparse";
+    rev = "ee74d1b53bd680748af14e737378de57e2a0a954";
+    hash = "sha256-8RzKNjnX+Bpr6keck5xQL1NdfqMGNLLOUfB+zz5Iac8=";
+  };
 in
 
 stdenv.mkDerivation rec {
   pname = "libavif";
-  version = "1.1.1";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "AOMediaCodec";
     repo = "libavif";
     rev = "v${version}";
-    hash = "sha256-kop1S4A/+hP2YdgoMXP7OMVPc2eoRnHpoBrPnW6KWyM=";
+    hash = "sha256-cT8Q/VEJ+r971cbuZX92Gf6UX2kMOyZd4Cs2xMxS0Tw=";
   };
 
+  # Adjust some tests to pass on aarch64
+  # FIXME: remove in next update
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/AOMediaCodec/libavif/commit/1e9ef51f32fa23bd7a94d8c01d5205334bc9c52f.patch";
+      hash = "sha256-4V7NpuJ+YNm103RMO47TIZaApTm3S6c5RKsjLZFNwYw=";
+    })
+
+    (fetchpatch {
+      url = "https://github.com/AOMediaCodec/libavif/commit/0f1618a25c5eba41b6fec947207d0a32ae3cc6c5.patch";
+      hash = "sha256-ORNhD4QtHmBcOYSajnZn7QMfRC3MF4rgUin/Vw+2ztA=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace contrib/gdk-pixbuf/avif.thumbnailer.in \
+      --replace-fail '@CMAKE_INSTALL_FULL_BINDIR@/gdk-pixbuf-thumbnailer' "$out/libexec/gdk-pixbuf-thumbnailer-avif"
+
+    ln -s ${libargparse} ext/libargparse
+  '';
+
   # reco: encode libaom slowest but best, decode dav1d fastest
 
   cmakeFlags = [
     "-DBUILD_SHARED_LIBS=ON"
-    "-DAVIF_CODEC_AOM=ON" # best encoder (slow but small)
-    "-DAVIF_CODEC_DAV1D=ON" # best decoder (fast)
-    "-DAVIF_CODEC_AOM_DECODE=OFF"
+    "-DAVIF_CODEC_AOM=SYSTEM" # best encoder (slow but small)
+    "-DAVIF_CODEC_DAV1D=SYSTEM" # best decoder (fast)
     "-DAVIF_BUILD_APPS=ON"
     "-DAVIF_BUILD_GDK_PIXBUF=ON"
     "-DAVIF_LIBSHARPYUV=SYSTEM"
+    "-DAVIF_LIBXML2=SYSTEM"
+    "-DAVIF_BUILD_TESTS=ON"
+    "-DAVIF_GTEST=SYSTEM"
   ];
 
   nativeBuildInputs = [
@@ -52,10 +85,12 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     gdk-pixbuf
+    gtest
     zlib
     libpng
     libjpeg
     libwebp
+    libxml2
   ];
 
   propagatedBuildInputs = [
@@ -64,13 +99,10 @@ stdenv.mkDerivation rec {
     libyuv
   ];
 
-  postPatch = ''
-    substituteInPlace contrib/gdk-pixbuf/avif.thumbnailer.in \
-      --replace '@CMAKE_INSTALL_FULL_BINDIR@/gdk-pixbuf-thumbnailer' "$out/libexec/gdk-pixbuf-thumbnailer-avif"
-  '';
-
   env.PKG_CONFIG_GDK_PIXBUF_2_0_GDK_PIXBUF_MODULEDIR = gdkPixbufModuleDir;
 
+  doCheck = true;
+
   postInstall =
     ''
       GDK_PIXBUF_MODULEDIR=${gdkPixbufModuleDir} \
