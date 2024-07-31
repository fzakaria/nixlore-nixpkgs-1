From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] pinocchio: add casadiSupport
Date: Wed, 31 Jul 2024 17:48:01 +0000
Message-ID: <331343.patch.73f6b8ac942f@nixpkgs.nixlore.dev>
In-Reply-To: <331343@nixpkgs.nixlore.dev>
References: <331343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331343/commits/73f6b8ac942f8caa72f81142c57bc256227ffe42
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pinocchio/default.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/pinocchio/default.nix b/pkgs/development/libraries/pinocchio/default.nix
index 347d8b4b2856..d922a7b3ce4d 100644
--- a/pkgs/development/libraries/pinocchio/default.nix
+++ b/pkgs/development/libraries/pinocchio/default.nix
@@ -2,10 +2,12 @@
 , stdenv
 , fetchFromGitHub
 , fetchpatch
+, casadi
 , cmake
 , boost
 , eigen
 , example-robot-data
+, casadiSupport ? !stdenv.isDarwin
 , collisionSupport ? true
 , console-bridge
 , jrl-cmakemodules
@@ -41,11 +43,14 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  # example-robot-data models are used in checks.
-  # Upstream provide them as git submodule, but we can use our own version instead.
   postPatch = ''
+    # example-robot-data models are used in checks.
+    # Upstream provide them as git submodule, but we can use our own version instead.
     rmdir models/example-robot-data
     ln -s ${example-robot-data.src} models/example-robot-data
+
+    # allow package:// uri use in examples
+    export ROS_PACKAGE_PATH=${example-robot-data}/share
   '';
 
   # CMAKE_BUILD_TYPE defaults to Release in this package,
@@ -75,11 +80,18 @@ stdenv.mkDerivation (finalAttrs: {
     python3Packages.eigenpy
   ] ++ lib.optionals (pythonSupport && collisionSupport) [
     python3Packages.hpp-fcl
+  ] ++ lib.optionals (!pythonSupport && casadiSupport) [
+    casadi
+  ] ++ lib.optionals (pythonSupport && casadiSupport) [
+    python3Packages.casadi
   ];
 
+  checkInputs = lib.optionals (pythonSupport && casadiSupport) [ python3Packages.matplotlib ];
+
   cmakeFlags = [
     (lib.cmakeBool "BUILD_PYTHON_INTERFACE" pythonSupport)
     (lib.cmakeBool "BUILD_WITH_LIBPYTHON" pythonSupport)
+    (lib.cmakeBool "BUILD_WITH_CASADI_SUPPORT" casadiSupport)
     (lib.cmakeBool "BUILD_WITH_COLLISION_SUPPORT" collisionSupport)
   ];
 
