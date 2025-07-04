From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] openmw: 0.48.0 -> 0.49.0
Date: Fri, 04 Jul 2025 23:58:42 +0000
Message-ID: <422562.patch.c1d083452c87@nixpkgs.nixlore.dev>
In-Reply-To: <422562@nixpkgs.nixlore.dev>
References: <422562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422562/commits/c1d083452c87b6d8ce68a5abf0ead26d5244a545
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 ...1-function-inclusion-fixes-for-gcc14.patch | 41 -------------------
 pkgs/games/openmw/default.nix                 | 24 +++++------
 2 files changed, 12 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/games/openmw/0001-function-inclusion-fixes-for-gcc14.patch

diff --git a/pkgs/games/openmw/0001-function-inclusion-fixes-for-gcc14.patch b/pkgs/games/openmw/0001-function-inclusion-fixes-for-gcc14.patch
deleted file mode 100644
index c0b6fb92a783..000000000000
--- a/pkgs/games/openmw/0001-function-inclusion-fixes-for-gcc14.patch
+++ /dev/null
@@ -1,41 +0,0 @@
-From 59f8403616e8db6dcf8f3489c44b61524044fe64 Mon Sep 17 00:00:00 2001
-From: Fernando Rodrigues <alpha@sigmasquadron.net>
-Date: Thu, 2 Jan 2025 04:28:42 +0000
-Subject: [PATCH] Function inclusion fixes for GCC 14
-
-This patch includes <algorithm> in bsa_file.cpp and <list> in
-charactermanager.hpp to prevent a build failure with GCC 14.
-
-Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
----
- apps/openmw/mwstate/charactermanager.hpp | 1 +
- components/bsa/bsa_file.cpp              | 1 +
- 2 files changed, 2 insertions(+)
-
-diff --git a/apps/openmw/mwstate/charactermanager.hpp b/apps/openmw/mwstate/charactermanager.hpp
-index 8b3f2b8f8f..fac73b3d44 100644
---- a/apps/openmw/mwstate/charactermanager.hpp
-+++ b/apps/openmw/mwstate/charactermanager.hpp
-@@ -4,6 +4,7 @@
- #include <boost/filesystem/path.hpp>
-
- #include "character.hpp"
-+#include <list>
-
- namespace MWState
- {
-diff --git a/components/bsa/bsa_file.cpp b/components/bsa/bsa_file.cpp
-index 4f795ec0d4..38e97b267b 100644
---- a/components/bsa/bsa_file.cpp
-+++ b/components/bsa/bsa_file.cpp
-@@ -25,6 +25,7 @@
-
- #include <components/files/constrainedfilestream.hpp>
-
-+#include <algorithm>
- #include <cassert>
-
- #include <boost/filesystem/path.hpp>
---
-2.47.0
-
diff --git a/pkgs/games/openmw/default.nix b/pkgs/games/openmw/default.nix
index 3315e64f52c2..89f27270844d 100644
--- a/pkgs/games/openmw/default.nix
+++ b/pkgs/games/openmw/default.nix
@@ -3,22 +3,23 @@
   stdenv,
   fetchFromGitLab,
   fetchpatch,
-  cmake,
-  pkg-config,
-  wrapQtAppsHook,
+
   SDL2,
   boost,
   bullet,
-  # Please unpin this on the next OpenMW release.
-  ffmpeg_6,
+  cmake,
+  ffmpeg,
   libXt,
   luajit,
   lz4,
   mygui,
   openal,
   openscenegraph,
+  pkg-config,
+  qttools,
   recastnavigation,
   unshield,
+  wrapQtAppsHook,
   yaml-cpp,
 }:
 
@@ -30,8 +31,8 @@ let
       (fetchpatch {
         # Darwin: Without this patch, OSG won't build osgdb_png.so, which is required by OpenMW.
         name = "darwin-osg-plugins-fix.patch";
-        url = "https://gitlab.com/OpenMW/openmw-dep/-/raw/0abe3c9c3858211028d881d7706813d606335f72/macos/osg.patch";
-        sha256 = "sha256-/CLRZofZHot8juH78VG1/qhTHPhy5DoPMN+oH8hC58U=";
+        url = "https://gitlab.com/OpenMW/openmw-dep/-/raw/1305497c009dc0e7a6a70fe14f0a2f92b96cbcb4/macos/osg.patch";
+        sha256 = "sha256-G8Y+fnR6FRGxECWrei/Ixch3A3PkRfH6b5q9iawsSCY=";
       })
     ];
     cmakeFlags =
@@ -66,17 +67,15 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "openmw";
-  version = "0.48.0";
+  version = "0.49.0";
 
   src = fetchFromGitLab {
     owner = "OpenMW";
     repo = "openmw";
     rev = "${pname}-${version}";
-    hash = "sha256-zkjVt3GfQZsFXl2Ht3lCuQtDMYQWxhdFO4aGSb3rsyo=";
+    hash = "sha256-Eyjn3jPpo0d7XENg0Ea/3MN60lZBSUAMkz1UtTiIP80=";
   };
 
-  patches = [ ./0001-function-inclusion-fixes-for-gcc14.patch ];
-
   postPatch = ''
     sed '1i#include <memory>' -i components/myguiplatform/myguidatamanager.cpp # gcc12
   ''
@@ -98,13 +97,14 @@ stdenv.mkDerivation rec {
     SDL2
     boost
     bullet'
-    ffmpeg_6
+    ffmpeg
     libXt
     luajit
     lz4
     mygui
     openal
     osg'
+    qttools
     recastnavigation
     unshield
     yaml-cpp
