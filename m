From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sfcgal: update patch to build process
Date: Thu, 19 Dec 2024 22:32:11 +0000
Message-ID: <366648.patch.1e23b095f9ea@nixpkgs.nixlore.dev>
In-Reply-To: <366648@nixpkgs.nixlore.dev>
References: <366648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366648/commits/1e23b095f9ea771e4d08e93d48c607fd1aa78fcf
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sf/sfcgal/cmake-fix.patch | 15 +++++++++++++--
 pkgs/by-name/sf/sfcgal/package.nix     |  5 ++++-
 2 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sf/sfcgal/cmake-fix.patch b/pkgs/by-name/sf/sfcgal/cmake-fix.patch
index 7ba92b0cf1c4..1614fe6323f3 100644
--- a/pkgs/by-name/sf/sfcgal/cmake-fix.patch
+++ b/pkgs/by-name/sf/sfcgal/cmake-fix.patch
@@ -1,8 +1,8 @@
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index a3babfae..11ea637c 100644
+index 07a6c2e5..37c33d92 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -209,7 +209,7 @@ if(NOT DEFINED CMAKE_INSTALL_LIBDIR)
+@@ -221,7 +221,7 @@ if(NOT DEFINED CMAKE_INSTALL_LIBDIR)
    set(CMAKE_INSTALL_LIBDIR "${_LIBDIR_DEFAULT}" CACHE PATH "object code libraries (${_LIBDIR_DEFAULT})")
  endif()
  
@@ -11,6 +11,17 @@ index a3babfae..11ea637c 100644
  SET(CMAKE_INSTALL_RPATH_USE_LINK_PATH TRUE)
  #SET(CMAKE_MACOSX_RPATH ON)
  
+@@ -260,6 +260,10 @@ if ( "${CMAKE_BUILD_TYPE}" STREQUAL "Debug" )
+ else()
+   set( SFCGAL_LIB_NAME "SFCGAL" )
+ endif()
++
++if ( UNIX )
++  include(GNUInstallDirs)
++endif()
+ #set( SFCGAL_LIB_NAME ${${CMAKE_BUILD_TYPE}
+ configure_file(${CMAKE_CURRENT_SOURCE_DIR}/sfcgal-config.in ${CMAKE_CURRENT_BINARY_DIR}/sfcgal-config @ONLY)
+ install( PROGRAMS ${CMAKE_CURRENT_BINARY_DIR}/sfcgal-config DESTINATION bin )
 diff --git a/sfcgal-config.in b/sfcgal-config.in
 index a0e992c5..49615c13 100755
 --- a/sfcgal-config.in
diff --git a/pkgs/by-name/sf/sfcgal/package.nix b/pkgs/by-name/sf/sfcgal/package.nix
index c5f107b71f91..7a1ba982d7f0 100644
--- a/pkgs/by-name/sf/sfcgal/package.nix
+++ b/pkgs/by-name/sf/sfcgal/package.nix
@@ -29,7 +29,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
-  patches = [ ./cmake-fix.patch ];
+  patches = [
+    # https://gitlab.com/sfcgal/SFCGAL/-/merge_requests/384
+    ./cmake-fix.patch
+  ];
 
   meta = {
     description = "C++ wrapper library around CGAL with the aim of supporting ISO 191007:2013 and OGC Simple Features for 3D operations";
