From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libajantv2: 17.1.3 -> 17.5.0
Date: Fri, 20 Jun 2025 16:36:04 +0000
Message-ID: <418477.patch.42445c1aee86@nixpkgs.nixlore.dev>
In-Reply-To: <418477@nixpkgs.nixlore.dev>
References: <418477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418477/commits/42445c1aee86f1655a0b65655cc5fd81ebb4d447
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libajantv2/package.nix        |  5 +++--
 .../li/libajantv2/use-system-mbedtls.patch    | 21 +++++++------------
 2 files changed, 10 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/li/libajantv2/package.nix b/pkgs/by-name/li/libajantv2/package.nix
index 2b9e8e9d03fa..849d65e00743 100644
--- a/pkgs/by-name/li/libajantv2/package.nix
+++ b/pkgs/by-name/li/libajantv2/package.nix
@@ -8,17 +8,18 @@
   mbedtls,
   udev,
   linuxPackages,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
   pname = "libajantv2";
-  version = "17.1.3";
+  version = "17.5.0";
 
   src = fetchFromGitHub {
     owner = "aja-video";
     repo = "libajantv2";
     rev = "ntv2_${builtins.replaceStrings [ "." ] [ "_" ] version}";
-    hash = "sha256-7APoPj2LnvdwfuVforoJz0YxKU1WmAgRqIfXao4IZmY=";
+    hash = "sha256-/BfFbBScS75TpUZEeYzAHd1PtnZgnCNfGtjwYPJJjkg=";
   };
   patches = [
     ./use-system-mbedtls.patch
diff --git a/pkgs/by-name/li/libajantv2/use-system-mbedtls.patch b/pkgs/by-name/li/libajantv2/use-system-mbedtls.patch
index 7654658a2c0b..380bb025d5f0 100644
--- a/pkgs/by-name/li/libajantv2/use-system-mbedtls.patch
+++ b/pkgs/by-name/li/libajantv2/use-system-mbedtls.patch
@@ -1,16 +1,9 @@
-Commit ID: 1aeee534119a22e717ce3d0e9f62c8791cd825b9
-Change ID: pzyrusopmyvtvnwnruvrltqtpqtzxrpo
-Author: Luke Granger-Brown <git@lukegb.com> (2024-12-20 18:03:16)
-Committer: Luke Granger-Brown <git@lukegb.com> (2024-12-20 18:03:25)
-
-    Use system mbedtls, rather than downloading from a random Git branch...
-
 diff --git a/ajantv2/CMakeLists.txt b/ajantv2/CMakeLists.txt
-index ffa572e9c8..74c23e8e4e 100644
+index 8037dd4b..aa6e6577 100644
 --- a/ajantv2/CMakeLists.txt
 +++ b/ajantv2/CMakeLists.txt
-@@ -52,49 +52,13 @@
- else()
+@@ -55,49 +55,13 @@ else()
+     endif()
      message(STATUS "NTV2 SDK will load signed 3rd-party plugins")
  
 -    set(MBEDTLS_INSTALL_DIR ${CMAKE_CURRENT_BINARY_DIR}/mbedtls-install)
@@ -23,7 +16,6 @@ index ffa572e9c8..74c23e8e4e 100644
 -        set(MBEDCRYPTO_LIBRARY ${MBEDTLS_LIBRARY_DIR}/mbedcrypto.lib)
 -        set(MBEDTLS_EXTRA_CONFIG_FLAGS
 -                "-DCMAKE_WINDOWS_EXPORT_ALL_SYMBOLS=ON"
--                "-DMSVC_STATIC_RUNTIME=ON"
 -                "-DCMAKE_MSVC_RUNTIME_LIBRARY=${CMAKE_MSVC_RUNTIME_LIBRARY}")
 -    elseif (CMAKE_SYSTEM_NAME MATCHES "^(Linux|Darwin)$")
 -        set(MBEDTLS_LIBRARY ${MBEDTLS_LIBRARY_DIR}/libmbedtls.a)
@@ -35,7 +27,7 @@ index ffa572e9c8..74c23e8e4e 100644
 -    # BUILD_BYPRODUCTS informing CMake where the .a files are located is required to make Ninja build work
 -    ExternalProject_Add(
 -        mbedtls
--        GIT_REPOSITORY https://github.com/aja-video/mbedtls.git
+-        GIT_REPOSITORY ${AJANTV2_MBEDTLS_URL}
 -        GIT_TAG fix-win-dll-cmake
 -        CMAKE_ARGS -DCMAKE_INSTALL_PREFIX=${MBEDTLS_INSTALL_DIR}
 -                    -DCMAKE_BUILD_TYPE=${CMAKE_BUILD_TYPE}
@@ -46,6 +38,7 @@ index ffa572e9c8..74c23e8e4e 100644
 -                    -DUSE_STATIC_MBEDTLS_LIBRARY=ON
 -                    -DUSE_SHARED_MBEDTLS_LIBRARY=OFF
 -                    ${MBEDTLS_EXTRA_CONFIG_FLAGS}
+-		CMAKE_CACHE_ARGS "-DCMAKE_OSX_ARCHITECTURES:STRING=${CMAKE_OSX_ARCHITECTURES}"
 -        BUILD_ALWAYS TRUE
 -        BUILD_BYPRODUCTS ${MBEDTLS_LIBRARY} ${MBEDX509_LIBRARY} ${MBEDCRYPTO_LIBRARY}
 -    )
@@ -62,7 +55,7 @@ index ffa572e9c8..74c23e8e4e 100644
  endif()
  
  
-@@ -668,10 +632,6 @@
+@@ -671,10 +635,6 @@ if (NOT TARGET ${PROJECT_NAME})
          aja_ntv2_log_build_info()
  
          add_library(${PROJECT_NAME} SHARED ${TARGET_SOURCES})
@@ -73,7 +66,7 @@ index ffa572e9c8..74c23e8e4e 100644
  
          target_compile_definitions(${PROJECT_NAME} PUBLIC
              ${TARGET_COMPILE_DEFS_DYNAMIC}
-@@ -687,10 +647,6 @@
+@@ -690,10 +650,6 @@ if (NOT TARGET ${PROJECT_NAME})
  
          add_library(${PROJECT_NAME} STATIC ${TARGET_SOURCES})
  
