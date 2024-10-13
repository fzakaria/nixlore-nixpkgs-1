From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] {libopenshot,libopenshot-audio}: nixfmt-rfc-style
Date: Sun, 13 Oct 2024 13:32:59 +0000
Message-ID: <348263.patch.aa5e3852b86e@nixpkgs.nixlore.dev>
In-Reply-To: <348263@nixpkgs.nixlore.dev>
References: <348263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348263/commits/aa5e3852b86e2f3c82ca13c085cefc1fe1608c64
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libopenshot-audio/default.nix   | 77 ++++++++++--------
 .../libraries/libopenshot/default.nix         | 80 ++++++++++---------
 2 files changed, 87 insertions(+), 70 deletions(-)

diff --git a/pkgs/development/libraries/libopenshot-audio/default.nix b/pkgs/development/libraries/libopenshot-audio/default.nix
index 070306638f2e..7c4861a26ea5 100644
--- a/pkgs/development/libraries/libopenshot-audio/default.nix
+++ b/pkgs/development/libraries/libopenshot-audio/default.nix
@@ -1,22 +1,28 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, alsa-lib
-, cmake
-, doxygen
-, libX11
-, libXcursor
-, libXext
-, libXft
-, libXinerama
-, libXrandr
-, pkg-config
-, zlib
-, darwin
+{
+  lib,
+  alsa-lib,
+  cmake,
+  darwin,
+  doxygen,
+  fetchFromGitHub,
+  libX11,
+  libXcursor,
+  libXext,
+  libXft,
+  libXinerama,
+  libXrandr,
+  pkg-config,
+  stdenv,
+  zlib,
 }:
 
 let
-  inherit (darwin.apple_sdk.frameworks) Accelerate AGL Cocoa Foundation;
+  inherit (darwin.apple_sdk.frameworks)
+    Accelerate
+    AGL
+    Cocoa
+    Foundation
+    ;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libopenshot-audio";
@@ -40,22 +46,29 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    alsa-lib
-  ] ++ (if stdenv.hostPlatform.isDarwin then [
-    Accelerate
-    AGL
-    Cocoa
-    Foundation
-    zlib
-  ] else [
-    libX11
-    libXcursor
-    libXext
-    libXft
-    libXinerama
-    libXrandr
-  ]);
+  buildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      alsa-lib
+    ]
+    ++ (
+      if stdenv.hostPlatform.isDarwin then
+        [
+          Accelerate
+          AGL
+          Cocoa
+          Foundation
+          zlib
+        ]
+      else
+        [
+          libX11
+          libXcursor
+          libXext
+          libXft
+          libXinerama
+          libXrandr
+        ]
+    );
 
   strictDeps = true;
 
diff --git a/pkgs/development/libraries/libopenshot/default.nix b/pkgs/development/libraries/libopenshot/default.nix
index 2f69713dabb6..8591756e5fe4 100644
--- a/pkgs/development/libraries/libopenshot/default.nix
+++ b/pkgs/development/libraries/libopenshot/default.nix
@@ -1,22 +1,23 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, alsa-lib
-, cmake
-, cppzmq
-, doxygen
-, ffmpeg
-, imagemagick
-, jsoncpp
-, libopenshot-audio
-, llvmPackages
-, pkg-config
-, python311Packages
-, qtbase
-, qtmultimedia
-, swig
-, zeromq
-, overrideSDK
+{
+  lib,
+  alsa-lib,
+  cmake,
+  cppzmq,
+  doxygen,
+  fetchFromGitHub,
+  ffmpeg,
+  imagemagick,
+  jsoncpp,
+  libopenshot-audio,
+  llvmPackages,
+  overrideSDK,
+  pkg-config,
+  python311Packages,
+  qtbase,
+  qtmultimedia,
+  stdenv,
+  swig,
+  zeromq,
 }:
 
 let
@@ -45,20 +46,28 @@ mkDerivation (finalAttrs: {
     swig
   ];
 
-  buildInputs = [
-    cppzmq
-    ffmpeg
-    imagemagick
-    jsoncpp
-    libopenshot-audio
-    python311Packages.python
-    qtbase
-    qtmultimedia
-    zeromq
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
-    alsa-lib
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    llvmPackages.openmp
+  buildInputs =
+    [
+      cppzmq
+      ffmpeg
+      imagemagick
+      jsoncpp
+      libopenshot-audio
+      python311Packages.python
+      qtbase
+      qtmultimedia
+      zeromq
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      alsa-lib
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      llvmPackages.openmp
+    ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "ENABLE_RUBY" false)
+    (lib.cmakeOptionType "filepath" "PYTHON_MODULE_PATH" python311Packages.python.sitePackages)
   ];
 
   strictDeps = true;
@@ -67,11 +76,6 @@ mkDerivation (finalAttrs: {
 
   doCheck = true;
 
-  cmakeFlags = [
-    (lib.cmakeBool "ENABLE_RUBY" false)
-    (lib.cmakeOptionType "filepath" "PYTHON_MODULE_PATH" python311Packages.python.sitePackages)
-  ];
-
   passthru = {
     inherit libopenshot-audio;
   };
