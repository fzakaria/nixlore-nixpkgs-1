From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pdal: 2.7.2 -> 2.8.0
Date: Fri, 06 Sep 2024 07:55:23 +0000
Message-ID: <340015.patch.f40e866b693e@nixpkgs.nixlore.dev>
In-Reply-To: <340015@nixpkgs.nixlore.dev>
References: <340015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340015/commits/f40e866b693e7e9c68df47e3440353597c4336a5
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pdal/default.nix      |  8 ++------
 pkgs/development/libraries/pdal/pdal.pc.in.patch | 12 ------------
 2 files changed, 2 insertions(+), 18 deletions(-)
 delete mode 100644 pkgs/development/libraries/pdal/pdal.pc.in.patch

diff --git a/pkgs/development/libraries/pdal/default.nix b/pkgs/development/libraries/pdal/default.nix
index c85459c244c9..a88dddf1ddae 100644
--- a/pkgs/development/libraries/pdal/default.nix
+++ b/pkgs/development/libraries/pdal/default.nix
@@ -28,19 +28,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pdal";
-  version = "2.7.2";
+  version = "2.8.0";
 
   src = fetchFromGitHub {
     owner = "PDAL";
     repo = "PDAL";
     rev = finalAttrs.version;
-    sha256 = "sha256-ukBZLr/iyYQ68sv9JWrR4YP0ahHfGhytgcWKPzrF3Ps=";
+    sha256 = "sha256-VHcUyYADmNzxZ+Ix56TNuaP9wG+vRlEl71cNM0uMaHg=";
   };
 
-  patches = [
-    ./pdal.pc.in.patch
-  ];
-
   nativeBuildInputs = [
     cmake
     pkg-config
diff --git a/pkgs/development/libraries/pdal/pdal.pc.in.patch b/pkgs/development/libraries/pdal/pdal.pc.in.patch
deleted file mode 100644
index 1d981c0f6a97..000000000000
--- a/pkgs/development/libraries/pdal/pdal.pc.in.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/apps/pdal.pc.in b/apps/pdal.pc.in
-index 6885221cacc8..a07ee82cea68 100644
---- a/apps/pdal.pc.in
-+++ b/apps/pdal.pc.in
-@@ -1,6 +1,6 @@
- prefix=@CMAKE_INSTALL_PREFIX@
- exec_prefix=@CMAKE_INSTALL_PREFIX@/bin
--libdir=@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_LIBDIR@
-+libdir=@CMAKE_INSTALL_FULL_LIBDIR@
- includedir=@CMAKE_INSTALL_PREFIX@/include
- 
- Name: PDAL
