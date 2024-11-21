From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] plfit: format with nixfmt-rfc-style
Date: Thu, 21 Nov 2024 15:17:41 +0000
Message-ID: <357921.patch.6e0747312ea9@nixpkgs.nixlore.dev>
In-Reply-To: <357921@nixpkgs.nixlore.dev>
References: <357921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357921/commits/6e0747312ea936469189a59ddc3b3a3e7205e4d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plfit/package.nix | 49 +++++++++++++++++--------------
 1 file changed, 27 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/pl/plfit/package.nix b/pkgs/by-name/pl/plfit/package.nix
index cb07f30df5a0..a5922d5a75e9 100644
--- a/pkgs/by-name/pl/plfit/package.nix
+++ b/pkgs/by-name/pl/plfit/package.nix
@@ -1,10 +1,11 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, python ? null
-, swig
-, llvmPackages
+{
+  cmake,
+  fetchFromGitHub,
+  lib,
+  llvmPackages,
+  python ? null,
+  stdenv,
+  swig,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -24,18 +25,22 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail ' ''${Python3_SITELIB}' ' ${placeholder "out"}/${python.sitePackages}'
   '';
 
-  nativeBuildInputs = [
-    cmake
-  ] ++ lib.optionals (python != null) [
-    python
-    swig
-  ];
-
-  cmakeFlags = [
-    "-DPLFIT_USE_OPENMP=ON"
-  ] ++ lib.optionals (python != null) [
-    "-DPLFIT_COMPILE_PYTHON_MODULE=ON"
-  ];
+  nativeBuildInputs =
+    [
+      cmake
+    ]
+    ++ lib.optionals (python != null) [
+      python
+      swig
+    ];
+
+  cmakeFlags =
+    [
+      "-DPLFIT_USE_OPENMP=ON"
+    ]
+    ++ lib.optionals (python != null) [
+      "-DPLFIT_COMPILE_PYTHON_MODULE=ON"
+    ];
 
   buildInputs = lib.optionals stdenv.cc.isClang [
     llvmPackages.openmp
@@ -43,11 +48,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
-  meta = with lib; {
+  meta = {
     description = "Fitting power-law distributions to empirical data";
     homepage = "https://github.com/ntamas/plfit";
     changelog = "https://github.com/ntamas/plfit/blob/${finalAttrs.src.rev}/CHANGELOG.md";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ dotlambda ];
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ dotlambda ];
   };
 })
