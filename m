From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tulip: format using nixfmt
Date: Thu, 07 Nov 2024 14:08:52 +0000
Message-ID: <354236.patch.b62797a3d7ed@nixpkgs.nixlore.dev>
In-Reply-To: <354236@nixpkgs.nixlore.dev>
References: <354236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354236/commits/b62797a3d7edb59cdbe96d5e5144705ef95884cf
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/misc/tulip/default.nix            | 41 +++++++++++++++----
 1 file changed, 34 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/science/misc/tulip/default.nix b/pkgs/applications/science/misc/tulip/default.nix
index 713238cc3f85..471431aefb49 100644
--- a/pkgs/applications/science/misc/tulip/default.nix
+++ b/pkgs/applications/science/misc/tulip/default.nix
@@ -1,6 +1,20 @@
-{ lib, stdenv, fetchurl, libxml2, freetype, libGLU, libGL, glew
-, qtbase, wrapQtAppsHook, autoPatchelfHook, python3
-, cmake, libjpeg, llvmPackages }:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  libxml2,
+  freetype,
+  libGLU,
+  libGL,
+  glew,
+  qtbase,
+  wrapQtAppsHook,
+  autoPatchelfHook,
+  python3,
+  cmake,
+  libjpeg,
+  llvmPackages,
+}:
 
 stdenv.mkDerivation rec {
   pname = "tulip";
@@ -11,12 +25,25 @@ stdenv.mkDerivation rec {
     hash = "sha256-7z21WkPi1v2AGishDmXZPAedMjgXPRnpUiHTzEnc5LY=";
   };
 
-  nativeBuildInputs = [ cmake wrapQtAppsHook ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+  nativeBuildInputs = [
+    cmake
+    wrapQtAppsHook
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
 
-  buildInputs = [ libxml2 freetype glew libjpeg qtbase python3 ]
+  buildInputs =
+    [
+      libxml2
+      freetype
+      glew
+      libjpeg
+      qtbase
+      python3
+    ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ llvmPackages.openmp ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ libGLU libGL ];
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      libGLU
+      libGL
+    ];
 
   qtWrapperArgs = [ ''--prefix PATH : ${lib.makeBinPath [ python3 ]}'' ];
 
