From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-file-transfer: 4.3 -> 4.4
Date: Wed, 02 Apr 2025 11:59:32 +0000
Message-ID: <395460.patch.8d7fd15d4804@nixpkgs.nixlore.dev>
In-Reply-To: <395460@nixpkgs.nixlore.dev>
References: <395460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395460/commits/8d7fd15d48048bcaa7408f1a6524f000f334fbb4
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin-dont-vendor-dependencies.patch          | 14 +++++++-------
 .../filesystems/android-file-transfer/default.nix  |  4 ++--
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/filesystems/android-file-transfer/darwin-dont-vendor-dependencies.patch b/pkgs/tools/filesystems/android-file-transfer/darwin-dont-vendor-dependencies.patch
index 6e0f38582cc7..4d1afac81a50 100644
--- a/pkgs/tools/filesystems/android-file-transfer/darwin-dont-vendor-dependencies.patch
+++ b/pkgs/tools/filesystems/android-file-transfer/darwin-dont-vendor-dependencies.patch
@@ -1,21 +1,21 @@
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 8b05ab0..81e31f5 100644
+index 574b354..1a62874 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -236,16 +236,6 @@ endif()
-
- if (''${CMAKE_SYSTEM_NAME} MATCHES "Darwin")
+@@ -254,16 +254,6 @@ endif()
+ 
+ if (${CMAKE_SYSTEM_NAME} MATCHES "Darwin")
  	set(MACOSX_BUNDLE_LIBS)
 -	if (OPENSSL_FOUND)
 -		list(APPEND MACOSX_BUNDLE_LIBS /usr/local/opt/openssl@1.1/lib/libcrypto.1.1.dylib)
 -	endif()
 -	if (TAGLIB_FOUND)
--		list(APPEND MACOSX_BUNDLE_LIBS /usr/local/opt/taglib/lib/libtag.1.dylib)
+-		list(APPEND MACOSX_BUNDLE_LIBS /usr/local/opt/taglib/lib/libtag.2.dylib)
 -	endif()
 -	if (FUSE_FOUND)
 -		list(APPEND MACOSX_BUNDLE_LIBS /usr/local/lib/libosxfuse.2.dylib)
 -	endif()
 -
  	set(MACOSX_BUNDLE_LIBS_INSTALL)
- 	set(MACOSX_BUNDLE_ROOT_DIR "''${CMAKE_INSTALL_PREFIX}/''${CMAKE_PROJECT_NAME}.app")
- 	message(STATUS "bundle root dir: ''${MACOSX_BUNDLE_ROOT_DIR}")
+ 	set(MACOSX_BUNDLE_ROOT_DIR "${CMAKE_INSTALL_PREFIX}/${CMAKE_PROJECT_NAME}.app")
+ 	message(STATUS "bundle root dir: ${MACOSX_BUNDLE_ROOT_DIR}")
diff --git a/pkgs/tools/filesystems/android-file-transfer/default.nix b/pkgs/tools/filesystems/android-file-transfer/default.nix
index d7a48f8ed9ed..d270cd8e7a6d 100644
--- a/pkgs/tools/filesystems/android-file-transfer/default.nix
+++ b/pkgs/tools/filesystems/android-file-transfer/default.nix
@@ -14,13 +14,13 @@
 
 mkDerivation rec {
   pname = "android-file-transfer";
-  version = "4.3";
+  version = "4.4";
 
   src = fetchFromGitHub {
     owner = "whoozle";
     repo = "android-file-transfer-linux";
     rev = "v${version}";
-    sha256 = "sha256-UOARMtOnG6tekmOsIWRZbl2y32mR0kPD6w7IHRG8VsU=";
+    sha256 = "sha256-1euoWM9KMauOkAp7g1FvY4olMiOg+La/Uk1QlQ3mKi8=";
   };
 
   patches = [ ./darwin-dont-vendor-dependencies.patch ];
