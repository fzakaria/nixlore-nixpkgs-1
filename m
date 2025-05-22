From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] freecad: clean up dependencies
Date: Thu, 22 May 2025 01:48:51 +0000
Message-ID: <409606.patch.06d5f7482107@nixpkgs.nixlore.dev>
In-Reply-To: <409606@nixpkgs.nixlore.dev>
References: <409606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409606/commits/06d5f7482107a61a8607751f8a47a8efc6078c44
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- libf2c: It was removed upstream in 2012 [1]. It was added to the nix package in 2011 in 60844f748802b546d1efb19ac0f4b3b501d4e203 and is no longer required.
- swig: move to nativeBuildInputs. `swig` is an interface compiler and is not required at runtime.
- doxygen: move to nativeBuildInputs. `doxygen` is required to build docs, but is unnecessary at runtime.

[1] https://github.com/FreeCAD/FreeCAD/commit/4af0ca1401716d47faec5d7111ffcd5281899f2c

(cherry picked from commit dd009f4a82e86d4a417ac5db59c5244b1c688742)
---
 pkgs/by-name/fr/freecad/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index cc7c7138ad4b..c31e52cdd9f4 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -10,7 +10,6 @@
   gfortran,
   gts,
   hdf5,
-  libf2c,
   libGLU,
   libredwg,
   libsForQt5,
@@ -81,6 +80,8 @@ freecad-utils.makeCustomizable (
         ninja
         pkg-config
         gfortran
+        swig
+        doxygen
         wrapGAppsHook3
       ]
       ++ lib.optionals (qtVersion == 5) [
@@ -93,7 +94,6 @@ freecad-utils.makeCustomizable (
       [
         boost
         coin3d
-        doxygen
         eigen
         fmt
         gitpython # for addon manager
@@ -101,7 +101,6 @@ freecad-utils.makeCustomizable (
         hdf5
         libGLU
         libXmu
-        libf2c
         matplotlib
         medfile
         mpi
@@ -115,7 +114,6 @@ freecad-utils.makeCustomizable (
         python
         pyyaml # (at least for) PyrateWorkbench
         scipy
-        swig
         vtk
         xercesc
         yaml-cpp
