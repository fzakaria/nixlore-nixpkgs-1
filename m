From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ccextractor: format with `nixfmt-rfc-style`
Date: Thu, 01 Aug 2024 21:35:44 +0000
Message-ID: <331615.patch.c3a8cb1e7b6f@nixpkgs.nixlore.dev>
In-Reply-To: <331615@nixpkgs.nixlore.dev>
References: <331615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331615/commits/c3a8cb1e7b6f40aa8603569cb80cc416df07b038
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/ccextractor/package.nix | 69 +++++++++++++++----------
 1 file changed, 43 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/cc/ccextractor/package.nix b/pkgs/by-name/cc/ccextractor/package.nix
index 3391210462c3..87cd3d6fc8ae 100644
--- a/pkgs/by-name/cc/ccextractor/package.nix
+++ b/pkgs/by-name/cc/ccextractor/package.nix
@@ -1,15 +1,16 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, pkg-config
-, cmake
-, libiconv
-, zlib
-, enableOcr ? true
-, makeWrapper
-, tesseract4
-, leptonica
-, ffmpeg_4
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  libiconv,
+  zlib,
+  enableOcr ? true,
+  makeWrapper,
+  tesseract4,
+  leptonica,
+  ffmpeg_4,
 }:
 
 stdenv.mkDerivation rec {
@@ -23,26 +24,42 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-usVAKBkdd8uz9cD5eLd0hnwGonOJLscRdc+iWDlNXVc=";
   };
 
-  postPatch = ''
-    # https://github.com/CCExtractor/ccextractor/issues/1467
-    sed -i '/allheaders.h/a#include <leptonica/pix_internal.h>' src/lib_ccx/ocr.c
-  '' + lib.optionalString stdenv.isDarwin ''
-    substituteInPlace src/CMakeLists.txt \
-    --replace 'add_definitions(-DGPAC_CONFIG_LINUX)' 'add_definitions(-DGPAC_CONFIG_DARWIN)'
-  '';
+  postPatch =
+    ''
+      # https://github.com/CCExtractor/ccextractor/issues/1467
+      sed -i '/allheaders.h/a#include <leptonica/pix_internal.h>' src/lib_ccx/ocr.c
+    ''
+    + lib.optionalString stdenv.isDarwin ''
+      substituteInPlace src/CMakeLists.txt \
+      --replace 'add_definitions(-DGPAC_CONFIG_LINUX)' 'add_definitions(-DGPAC_CONFIG_DARWIN)'
+    '';
 
   cmakeDir = "../src";
 
-  nativeBuildInputs = [ pkg-config cmake makeWrapper ];
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    makeWrapper
+  ];
 
-  buildInputs = [ zlib ]
+  buildInputs =
+    [ zlib ]
     ++ lib.optional (!stdenv.isLinux) libiconv
-    ++ lib.optionals enableOcr [ leptonica tesseract4 ffmpeg_4 ];
+    ++ lib.optionals enableOcr [
+      leptonica
+      tesseract4
+      ffmpeg_4
+    ];
 
-  cmakeFlags = [
-    # file RPATH_CHANGE could not write new RPATH:
-    "-DCMAKE_SKIP_BUILD_RPATH=ON"
-  ] ++ lib.optionals enableOcr [ "-DWITH_OCR=on" "-DWITH_HARDSUBX=on" ];
+  cmakeFlags =
+    [
+      # file RPATH_CHANGE could not write new RPATH:
+      "-DCMAKE_SKIP_BUILD_RPATH=ON"
+    ]
+    ++ lib.optionals enableOcr [
+      "-DWITH_OCR=on"
+      "-DWITH_HARDSUBX=on"
+    ];
 
   postInstall = lib.optionalString enableOcr ''
     wrapProgram "$out/bin/ccextractor" \
