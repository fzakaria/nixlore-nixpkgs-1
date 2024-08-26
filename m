From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] hpp-fcl: nixfmt
Date: Mon, 26 Aug 2024 20:27:43 +0000
Message-ID: <337549.patch.ec841f6b6549@nixpkgs.nixlore.dev>
In-Reply-To: <337549@nixpkgs.nixlore.dev>
References: <337549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337549/commits/ec841f6b65496e3ed42fe907c8b9190a8ea6ae96
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/hpp-fcl/default.nix | 65 ++++++++++---------
 1 file changed, 35 insertions(+), 30 deletions(-)

diff --git a/pkgs/development/libraries/hpp-fcl/default.nix b/pkgs/development/libraries/hpp-fcl/default.nix
index c3d5f1185bfe..55e0b469b36e 100644
--- a/pkgs/development/libraries/hpp-fcl/default.nix
+++ b/pkgs/development/libraries/hpp-fcl/default.nix
@@ -1,16 +1,17 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, doxygen
-, boost
-, eigen
-, assimp
-, octomap
-, qhull
-, pythonSupport ? false
-, python3Packages
-, zlib
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  doxygen,
+  boost,
+  eigen,
+  assimp,
+  octomap,
+  qhull,
+  pythonSupport ? false,
+  python3Packages,
+  zlib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -30,22 +31,23 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     doxygen
-  ] ++ lib.optionals pythonSupport [
-    python3Packages.numpy
-  ];
+  ] ++ lib.optionals pythonSupport [ python3Packages.numpy ];
 
-  propagatedBuildInputs = [
-    assimp
-    qhull
-    octomap
-    zlib
-  ] ++ lib.optionals (!pythonSupport) [
-    boost
-    eigen
-  ] ++ lib.optionals pythonSupport [
-    python3Packages.boost
-    python3Packages.eigenpy
-  ];
+  propagatedBuildInputs =
+    [
+      assimp
+      qhull
+      octomap
+      zlib
+    ]
+    ++ lib.optionals (!pythonSupport) [
+      boost
+      eigen
+    ]
+    ++ lib.optionals pythonSupport [
+      python3Packages.boost
+      python3Packages.eigenpy
+    ];
 
   cmakeFlags = [
     (lib.cmakeBool "HPP_FCL_HAS_QHULL" true)
@@ -60,13 +62,16 @@ stdenv.mkDerivation (finalAttrs: {
     python -c "import hppfcl"
   '';
 
-  outputs = [ "dev" "out" "doc" ];
+  outputs = [
+    "dev"
+    "out"
+    "doc"
+  ];
   postFixup = ''
     moveToOutput share/ament_index "$dev"
     moveToOutput share/${finalAttrs.pname} "$dev"
   '';
 
-
   meta = with lib; {
     description = "Extension of the Flexible Collision Library";
     homepage = "https://github.com/humanoid-path-planner/hpp-fcl";
