From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wxGTK32: reformat with nixfmt
Date: Mon, 06 Jan 2025 13:13:39 +0000
Message-ID: <371435.patch.fa8055ec155e@nixpkgs.nixlore.dev>
In-Reply-To: <371435@nixpkgs.nixlore.dev>
References: <371435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371435/commits/fa8055ec155e03479ec9e967388f7acc21d4fdca
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/wxwidgets/wxGTK32.nix           | 177 ++++++++++--------
 1 file changed, 94 insertions(+), 83 deletions(-)

diff --git a/pkgs/development/libraries/wxwidgets/wxGTK32.nix b/pkgs/development/libraries/wxwidgets/wxGTK32.nix
index bf53ecc7ad59..0ceca1866cc4 100644
--- a/pkgs/development/libraries/wxwidgets/wxGTK32.nix
+++ b/pkgs/development/libraries/wxwidgets/wxGTK32.nix
@@ -1,30 +1,31 @@
-{ lib
-, stdenv
-, curl
-, expat
-, fetchFromGitHub
-, gst_all_1
-, gtk3
-, libGL
-, libGLU
-, libSM
-, libXinerama
-, libXtst
-, libXxf86vm
-, libpng
-, libtiff
-, libjpeg_turbo
-, zlib
-, pcre2
-, pkg-config
-, xorgproto
-, compat28 ? false
-, compat30 ? true
-, unicode ? true
-, withMesa ? !stdenv.hostPlatform.isDarwin
-, withWebKit ? true
-, webkitgtk_4_0
-, setfile
+{
+  lib,
+  stdenv,
+  curl,
+  expat,
+  fetchFromGitHub,
+  gst_all_1,
+  gtk3,
+  libGL,
+  libGLU,
+  libSM,
+  libXinerama,
+  libXtst,
+  libXxf86vm,
+  libpng,
+  libtiff,
+  libjpeg_turbo,
+  zlib,
+  pcre2,
+  pkg-config,
+  xorgproto,
+  compat28 ? false,
+  compat30 ? true,
+  unicode ? true,
+  withMesa ? !stdenv.hostPlatform.isDarwin,
+  withWebKit ? true,
+  webkitgtk_4_0,
+  setfile,
 }:
 let
   catch = fetchFromGitHub {
@@ -54,65 +55,75 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [
-    gst_all_1.gst-plugins-base
-    gst_all_1.gstreamer
-    libpng
-    libtiff
-    libjpeg_turbo
-    zlib
-    pcre2
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
-    curl
-    gtk3
-    libSM
-    libXinerama
-    libXtst
-    libXxf86vm
-    xorgproto
-  ]
-  ++ lib.optional withMesa libGLU
-  ++ lib.optional (withWebKit && stdenv.hostPlatform.isLinux) webkitgtk_4_0
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    expat
-    setfile
-  ];
+  buildInputs =
+    [
+      gst_all_1.gst-plugins-base
+      gst_all_1.gstreamer
+      libpng
+      libtiff
+      libjpeg_turbo
+      zlib
+      pcre2
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      curl
+      gtk3
+      libSM
+      libXinerama
+      libXtst
+      libXxf86vm
+      xorgproto
+    ]
+    ++ lib.optional withMesa libGLU
+    ++ lib.optional (withWebKit && stdenv.hostPlatform.isLinux) webkitgtk_4_0
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      expat
+      setfile
+    ];
 
-  configureFlags = [
-    "--disable-precomp-headers"
-    # This is the default option, but be explicit
-    "--disable-monolithic"
-    "--enable-mediactrl"
-    "--with-nanosvg"
-    "--disable-rpath"
-    "--enable-repro-build"
-    "--enable-webrequest"
-    (if compat28 then "--enable-compat28" else "--disable-compat28")
-    (if compat30 then "--enable-compat30" else "--disable-compat30")
-  ] ++ lib.optional unicode "--enable-unicode"
-  ++ lib.optional withMesa "--with-opengl"
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    "--with-osx_cocoa"
-    "--with-libiconv"
-    "--with-urlsession" # for wxWebRequest
-  ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    "--with-libcurl" # for wxWebRequest
-  ] ++ lib.optionals withWebKit [
-    "--enable-webview"
-    "--enable-webviewwebkit"
-  ];
+  configureFlags =
+    [
+      "--disable-precomp-headers"
+      # This is the default option, but be explicit
+      "--disable-monolithic"
+      "--enable-mediactrl"
+      "--with-nanosvg"
+      "--disable-rpath"
+      "--enable-repro-build"
+      "--enable-webrequest"
+      (if compat28 then "--enable-compat28" else "--disable-compat28")
+      (if compat30 then "--enable-compat30" else "--disable-compat30")
+    ]
+    ++ lib.optional unicode "--enable-unicode"
+    ++ lib.optional withMesa "--with-opengl"
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      "--with-osx_cocoa"
+      "--with-libiconv"
+      "--with-urlsession" # for wxWebRequest
+    ]
+    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+      "--with-libcurl" # for wxWebRequest
+    ]
+    ++ lib.optionals withWebKit [
+      "--enable-webview"
+      "--enable-webviewwebkit"
+    ];
 
-  SEARCH_LIB = lib.optionalString (!stdenv.hostPlatform.isDarwin) "${libGLU.out}/lib ${libGL.out}/lib";
+  SEARCH_LIB = lib.optionalString (
+    !stdenv.hostPlatform.isDarwin
+  ) "${libGLU.out}/lib ${libGL.out}/lib";
 
-  preConfigure = ''
-    cp -r ${catch}/* 3rdparty/catch/
-    cp -r ${nanosvg}/* 3rdparty/nanosvg/
-  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace configure \
-      --replace 'ac_cv_prog_SETFILE="/Developer/Tools/SetFile"' 'ac_cv_prog_SETFILE="${setfile}/bin/SetFile"'
-    substituteInPlace configure \
-      --replace "-framework System" "-lSystem"
-  '';
+  preConfigure =
+    ''
+      cp -r ${catch}/* 3rdparty/catch/
+      cp -r ${nanosvg}/* 3rdparty/nanosvg/
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace configure \
+        --replace 'ac_cv_prog_SETFILE="/Developer/Tools/SetFile"' 'ac_cv_prog_SETFILE="${setfile}/bin/SetFile"'
+      substituteInPlace configure \
+        --replace "-framework System" "-lSystem"
+    '';
 
   postInstall = "
     pushd $out/include
