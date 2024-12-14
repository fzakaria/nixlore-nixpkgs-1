From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gegl: Format expression
Date: Sat, 14 Dec 2024 06:55:36 +0000
Message-ID: <365127.patch.79dde0b25594@nixpkgs.nixlore.dev>
In-Reply-To: <365127@nixpkgs.nixlore.dev>
References: <365127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365127/commits/79dde0b25594529714e7742512ca28251cc240e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gegl/default.nix | 157 +++++++++++---------
 1 file changed, 84 insertions(+), 73 deletions(-)

diff --git a/pkgs/development/libraries/gegl/default.nix b/pkgs/development/libraries/gegl/default.nix
index 95cdef473467..2470c88b77fc 100644
--- a/pkgs/development/libraries/gegl/default.nix
+++ b/pkgs/development/libraries/gegl/default.nix
@@ -1,44 +1,49 @@
-{ lib
-, stdenv
-, fetchurl
-, pkg-config
-, vala
-, gi-docgen
-, gobject-introspection
-, glib
-, babl
-, libpng
-, llvmPackages
-, cairo
-, libjpeg
-, librsvg
-, lensfun
-, libspiro
-, maxflow
-, netsurf
-, pango
-, poly2tri-c
-, poppler
-, bzip2
-, json-glib
-, gettext
-, meson
-, ninja
-, libraw
-, gexiv2
-, libwebp
-, luajit
-, openexr
-, OpenCL
-, suitesparse
-, withLuaJIT ? lib.meta.availableOn stdenv.hostPlatform luajit
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  vala,
+  gi-docgen,
+  gobject-introspection,
+  glib,
+  babl,
+  libpng,
+  llvmPackages,
+  cairo,
+  libjpeg,
+  librsvg,
+  lensfun,
+  libspiro,
+  maxflow,
+  netsurf,
+  pango,
+  poly2tri-c,
+  poppler,
+  bzip2,
+  json-glib,
+  gettext,
+  meson,
+  ninja,
+  libraw,
+  gexiv2,
+  libwebp,
+  luajit,
+  openexr,
+  OpenCL,
+  suitesparse,
+  withLuaJIT ? lib.meta.availableOn stdenv.hostPlatform luajit,
 }:
 
 stdenv.mkDerivation rec {
   pname = "gegl";
   version = "0.4.48";
 
-  outputs = [ "out" "dev" "devdoc" ];
+  outputs = [
+    "out"
+    "dev"
+    "devdoc"
+  ];
   outputBin = "dev";
 
   src = fetchurl {
@@ -56,31 +61,35 @@ stdenv.mkDerivation rec {
     gi-docgen
   ];
 
-  buildInputs = [
-    libpng
-    cairo
-    libjpeg
-    librsvg
-    lensfun
-    libspiro
-    maxflow
-    netsurf.libnsgif
-    pango
-    poly2tri-c
-    poppler
-    bzip2
-    libraw
-    libwebp
-    gexiv2
-    openexr
-    suitesparse
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    OpenCL
-  ] ++ lib.optionals stdenv.cc.isClang [
-    llvmPackages.openmp
-  ] ++ lib.optionals withLuaJIT [
-    luajit
-  ];
+  buildInputs =
+    [
+      libpng
+      cairo
+      libjpeg
+      librsvg
+      lensfun
+      libspiro
+      maxflow
+      netsurf.libnsgif
+      pango
+      poly2tri-c
+      poppler
+      bzip2
+      libraw
+      libwebp
+      gexiv2
+      openexr
+      suitesparse
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      OpenCL
+    ]
+    ++ lib.optionals stdenv.cc.isClang [
+      llvmPackages.openmp
+    ]
+    ++ lib.optionals withLuaJIT [
+      luajit
+    ];
 
   # for gegl-4.0.pc
   propagatedBuildInputs = [
@@ -89,19 +98,21 @@ stdenv.mkDerivation rec {
     babl
   ];
 
-  mesonFlags = [
-    "-Dmrg=disabled" # not sure what that is
-    "-Dsdl2=disabled"
-    "-Dpygobject=disabled"
-    "-Dlibav=disabled"
-    "-Dlibv4l=disabled"
-    "-Dlibv4l2=disabled"
-    # Disabled due to multiple vulnerabilities, see
-    # https://github.com/NixOS/nixpkgs/pull/73586
-    "-Djasper=disabled"
-  ] ++ lib.optionals (!withLuaJIT) [
-    "-Dlua=disabled"
-  ];
+  mesonFlags =
+    [
+      "-Dmrg=disabled" # not sure what that is
+      "-Dsdl2=disabled"
+      "-Dpygobject=disabled"
+      "-Dlibav=disabled"
+      "-Dlibv4l=disabled"
+      "-Dlibv4l2=disabled"
+      # Disabled due to multiple vulnerabilities, see
+      # https://github.com/NixOS/nixpkgs/pull/73586
+      "-Djasper=disabled"
+    ]
+    ++ lib.optionals (!withLuaJIT) [
+      "-Dlua=disabled"
+    ];
 
   postPatch = ''
     chmod +x tests/opencl/opencl_test.sh
