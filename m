From: "marius david" <marius@mariusdavid.fr>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_openmw:_update_OSG=E2=80=99s_fork_to_fix_some_colla?= =?utf-8?q?da_error?=
Date: Mon, 02 Sep 2024 17:13:35 +0000
Message-ID: <339058.patch.f064e2db5623@nixpkgs.nixlore.dev>
In-Reply-To: <339058@nixpkgs.nixlore.dev>
References: <339058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339058/commits/f064e2db5623b3a35d8f3e0024d19ded377d5493
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openmw/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/openmw/default.nix b/pkgs/games/openmw/default.nix
index edeed841c923..77bc98a5e4f8 100644
--- a/pkgs/games/openmw/default.nix
+++ b/pkgs/games/openmw/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitLab
+, fetchFromGitHub
 , fetchpatch
 , cmake
 , pkg-config
@@ -27,12 +28,21 @@ let
   GL = "GLVND"; # or "LEGACY";
 
   osg' = (openscenegraph.override { colladaSupport = true; }).overrideDerivation (old: {
+    version = "openmw-unstable-01-07-2024";
+    # A dev recommended using the latest 3.6 branch. Seems to work well and fix a bug related to collada
+    # randomly not loading compared to the one referenced in the flatpak build script.
+    src = fetchFromGitHub {
+      owner = "openmw";
+      repo = "osg";
+      rev = "43faf6fa88bd236e0911a5340bfbcbc25b3a98d9";
+      sha256 = "sha256-P/959OYW9F3hjgo3QdjVfNuCzS8e7y7oxpVj4Kcl1X4=";
+    };
     patches = [
       (fetchpatch {
         # Darwin: Without this patch, OSG won't build osgdb_png.so, which is required by OpenMW.
         name = "darwin-osg-plugins-fix.patch";
-        url = "https://gitlab.com/OpenMW/openmw-dep/-/raw/0abe3c9c3858211028d881d7706813d606335f72/macos/osg.patch";
-        sha256 = "sha256-/CLRZofZHot8juH78VG1/qhTHPhy5DoPMN+oH8hC58U=";
+        url = "https://gitlab.com/OpenMW/openmw-dep/-/raw/1305497c009dc0e7a6a70fe14f0a2f92b96cbcb4/macos/osg.patch";
+        sha256 = "sha256-G8Y+fnR6FRGxECWrei/Ixch3A3PkRfH6b5q9iawsSCY=";
       })
     ];
     cmakeFlags = (old.cmakeFlags or [ ]) ++ [
