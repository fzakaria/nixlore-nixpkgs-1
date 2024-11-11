From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] minetest: format
Date: Mon, 11 Nov 2024 16:36:15 +0000
Message-ID: <355231.patch.5fef87ae0805@nixpkgs.nixlore.dev>
In-Reply-To: <355231@nixpkgs.nixlore.dev>
References: <355231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355231/commits/5fef87ae08053e6fa2f52fa97a5832adc9b632b8
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Format to match the new standards in nixpkgs
---
 pkgs/games/minetest/default.nix | 192 +++++++++++++++++---------------
 1 file changed, 103 insertions(+), 89 deletions(-)

diff --git a/pkgs/games/minetest/default.nix b/pkgs/games/minetest/default.nix
index b783765df88b..ce7fee501eb3 100644
--- a/pkgs/games/minetest/default.nix
+++ b/pkgs/games/minetest/default.nix
@@ -1,43 +1,44 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, gitUpdater
-, cmake
-, coreutils
-, libpng
-, bzip2
-, curl
-, libogg
-, jsoncpp
-, libjpeg
-, libGLU
-, openal
-, libvorbis
-, sqlite
-, luajit
-, freetype
-, gettext
-, doxygen
-, ncurses
-, graphviz
-, xorg
-, gmp
-, libspatialindex
-, leveldb
-, postgresql
-, hiredis
-, libiconv
-, ninja
-, prometheus-cpp
-, OpenGL
-, OpenAL ? openal
-, Carbon
-, Cocoa
-, Kernel
-, buildClient ? true
-, buildServer ? true
-, SDL2
-, useSDL2 ? false
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gitUpdater,
+  cmake,
+  coreutils,
+  libpng,
+  bzip2,
+  curl,
+  libogg,
+  jsoncpp,
+  libjpeg,
+  libGLU,
+  openal,
+  libvorbis,
+  sqlite,
+  luajit,
+  freetype,
+  gettext,
+  doxygen,
+  ncurses,
+  graphviz,
+  xorg,
+  gmp,
+  libspatialindex,
+  leveldb,
+  postgresql,
+  hiredis,
+  libiconv,
+  ninja,
+  prometheus-cpp,
+  OpenGL,
+  OpenAL ? openal,
+  Carbon,
+  Cocoa,
+  Kernel,
+  buildClient ? true,
+  buildServer ? true,
+  SDL2,
+  useSDL2 ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -81,56 +82,66 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
   ];
 
-  buildInputs = [
-    jsoncpp
-    gettext
-    freetype
-    sqlite
-    curl
-    bzip2
-    ncurses
-    gmp
-    libspatialindex
-  ] ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform luajit) luajit
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    libiconv
-    OpenGL
-    OpenAL
-    Carbon
-    Cocoa
-    Kernel
-  ] ++ lib.optionals buildClient [
-    libpng
-    libjpeg
-    libGLU
-    openal
-    libogg
-    libvorbis
-  ] ++ lib.optionals (buildClient && useSDL2) [
-    SDL2
-  ] ++ lib.optionals (buildClient && !stdenv.hostPlatform.isDarwin && !useSDL2) [
-    xorg.libX11
-    xorg.libXi
-  ] ++ lib.optionals buildServer [
-    leveldb
-    postgresql
-    hiredis
-    prometheus-cpp
-  ];
+  buildInputs =
+    [
+      jsoncpp
+      gettext
+      freetype
+      sqlite
+      curl
+      bzip2
+      ncurses
+      gmp
+      libspatialindex
+    ]
+    ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform luajit) luajit
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      libiconv
+      OpenGL
+      OpenAL
+      Carbon
+      Cocoa
+      Kernel
+    ]
+    ++ lib.optionals buildClient [
+      libpng
+      libjpeg
+      libGLU
+      openal
+      libogg
+      libvorbis
+    ]
+    ++ lib.optionals (buildClient && useSDL2) [
+      SDL2
+    ]
+    ++ lib.optionals (buildClient && !stdenv.hostPlatform.isDarwin && !useSDL2) [
+      xorg.libX11
+      xorg.libXi
+    ]
+    ++ lib.optionals buildServer [
+      leveldb
+      postgresql
+      hiredis
+      prometheus-cpp
+    ];
 
-  postPatch = ''
-    substituteInPlace src/filesys.cpp \
-      --replace-fail "/bin/rm" "${coreutils}/bin/rm"
-  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    sed -i '/pagezero_size/d;/fixup_bundle/d' src/CMakeLists.txt
-  '';
+  postPatch =
+    ''
+      substituteInPlace src/filesys.cpp \
+        --replace-fail "/bin/rm" "${coreutils}/bin/rm"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      sed -i '/pagezero_size/d;/fixup_bundle/d' src/CMakeLists.txt
+    '';
 
-  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
-    patchShebangs $out
-  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/Applications
-    mv $out/minetest.app $out/Applications
-  '';
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      patchShebangs $out
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p $out/Applications
+      mv $out/minetest.app $out/Applications
+    '';
 
   doCheck = true;
 
@@ -144,7 +155,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Infinite-world block sandbox game";
     license = licenses.lgpl21Plus;
     platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [ fpletz fgaz ];
+    maintainers = with maintainers; [
+      fpletz
+      fgaz
+    ];
     mainProgram = if buildClient then "minetest" else "minetestserver";
   };
 })
