From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] efficient-compression-tool: 0.9.1 -> 0.9.5
Date: Thu, 05 Jun 2025 00:24:09 +0000
Message-ID: <414094.patch.41c7def94690@nixpkgs.nixlore.dev>
In-Reply-To: <414094@nixpkgs.nixlore.dev>
References: <414094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414094/commits/41c7def9469024bf09801d547a2ebea7ea812240
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0a6b7417df35db198888275a2c16a7dd8174220e)
---
 .../ef/efficient-compression-tool/package.nix |  53 ++++++---
 .../use-nixpkgs-libpng.patch                  | 108 ------------------
 2 files changed, 38 insertions(+), 123 deletions(-)
 delete mode 100644 pkgs/by-name/ef/efficient-compression-tool/use-nixpkgs-libpng.patch

diff --git a/pkgs/by-name/ef/efficient-compression-tool/package.nix b/pkgs/by-name/ef/efficient-compression-tool/package.nix
index 7b01069437d9..659fceca90f7 100644
--- a/pkgs/by-name/ef/efficient-compression-tool/package.nix
+++ b/pkgs/by-name/ef/efficient-compression-tool/package.nix
@@ -6,27 +6,42 @@
   cmake,
   nasm,
   libpng,
+  nix-update-script,
+  versionCheckHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "efficient-compression-tool";
-  version = "0.9.1";
+  version = "0.9.5";
 
   src = fetchFromGitHub {
     owner = "fhanau";
     repo = "Efficient-Compression-Tool";
-    rev = "v${version}";
-    hash = "sha256-TSV5QXf6GuHAwQrde3Zo9MA1rtpAhtRg0UTzMkBnHB8=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mlqRDYwgLiB/mRaXkkPTCLiDGxTXqEgu5Nz5jhr1Hsg=";
     fetchSubmodules = true;
   };
 
+  # devendor libpng
+  postPatch = ''
+    substituteInPlace src/CMakeLists.txt \
+      --replace-fail 'if(EXISTS "''${CMAKE_SOURCE_DIR}/../.git" AND NOT EXISTS "''${CMAKE_SOURCE_DIR}/../src/libpng/README")' 'if(False)' \
+      --replace-fail 'file(COPY ''${CMAKE_SOURCE_DIR}/pngusr.h DESTINATION ''${CMAKE_SOURCE_DIR}/libpng/)' ""
+    substituteInPlace src/optipng/CMakeLists.txt \
+      --replace-fail 'set(PNG_BUILD_ZLIB ON CACHE BOOL "use custom zlib within libpng" FORCE)' "" \
+      --replace-fail 'add_subdirectory(../libpng libpng EXCLUDE_FROM_ALL)' "" \
+      --replace-fail 'png_static)' 'png)'
+    substituteInPlace src/optipng/image.h src/optipng/trans.h \
+      --replace-fail '#include "../libpng/png.h"' '#include <png.h>'
+    substituteInPlace src/optipng/opngreduc/opngreduc.h \
+      --replace-fail '#include "../../libpng/png.h"' '#include <png.h>'
+  '';
+
   nativeBuildInputs = [
     cmake
     nasm
   ];
 
-  patches = [ ./use-nixpkgs-libpng.patch ];
-
   buildInputs = [
     boost
     libpng
@@ -36,17 +51,25 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [ "-DECT_FOLDER_SUPPORT=ON" ];
 
-  CXXFLAGS = [
-    # GCC 13: error: 'uint32_t' does not name a type
-    "-include cstdint"
-  ];
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
+  versionCheckProgramArg = "-help";
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
 
-  meta = with lib; {
+  meta = {
     description = "Fast and effective C++ file optimizer";
     homepage = "https://github.com/fhanau/Efficient-Compression-Tool";
-    license = licenses.asl20;
-    maintainers = [ maintainers.lunik1 ];
-    platforms = platforms.linux;
+    changelog = "https://github.com/fhanau/Efficient-Compression-Tool/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      jwillikers
+      lunik1
+    ];
+    platforms = lib.platforms.all;
     mainProgram = "ect";
   };
-}
+})
diff --git a/pkgs/by-name/ef/efficient-compression-tool/use-nixpkgs-libpng.patch b/pkgs/by-name/ef/efficient-compression-tool/use-nixpkgs-libpng.patch
deleted file mode 100644
index f165b2b95506..000000000000
--- a/pkgs/by-name/ef/efficient-compression-tool/use-nixpkgs-libpng.patch
+++ /dev/null
@@ -1,108 +0,0 @@
-diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
-index d18843c..a9df1fb 100644
---- a/src/CMakeLists.txt
-+++ b/src/CMakeLists.txt
-@@ -8,11 +8,6 @@ if(NOT CMAKE_BUILD_TYPE)
- 	set(CMAKE_BUILD_TYPE Release)
- endif()
- 
--# Check that submodules are present only if source was downloaded with git
--if(EXISTS "${CMAKE_SOURCE_DIR}/../.git" AND NOT EXISTS "${CMAKE_SOURCE_DIR}/../src/libpng/README")
--    message (FATAL_ERROR "Submodules are not initialized. Run \n\tgit submodule update --init --recursive\n within the repository")
--endif()
--
- add_executable(ect
- 	main.cpp
- 	gztools.cpp
-@@ -56,7 +51,6 @@ add_subdirectory(lodepng EXCLUDE_FROM_ALL)
- add_subdirectory(miniz EXCLUDE_FROM_ALL)
- add_subdirectory(zlib EXCLUDE_FROM_ALL)
- add_subdirectory(zopfli EXCLUDE_FROM_ALL)
--file(COPY ${CMAKE_SOURCE_DIR}/pngusr.h DESTINATION ${CMAKE_SOURCE_DIR}/libpng/)
- add_subdirectory(optipng EXCLUDE_FROM_ALL)
- # Mozjpeg changes the install prefix if it thinks the current is defaulted
- set(CMAKE_INSTALL_PREFIX_INITIALIZED_TO_DEFAULT FALSE)
-diff --git a/src/Makefile b/src/Makefile
-index cc24367..7aa9f0a 100755
---- a/src/Makefile
-+++ b/src/Makefile
-@@ -18,7 +18,7 @@ CXXSRC = support.cpp zopflipng.cpp zopfli/deflate.cpp zopfli/zopfli_gzip.cpp zop
- lodepng/lodepng.cpp lodepng/lodepng_util.cpp optipng/codec.cpp optipng/optipng.cpp jpegtran.cpp gztools.cpp \
- leanify/zip.cpp leanify/leanify.cpp
- 
--.PHONY: libpng mozjpeg deps bin all install
-+.PHONY: mozjpeg deps bin all install
- all: deps bin
- 
- bin: deps
-@@ -33,9 +33,6 @@ libz.a:
- 	cd zlib/; \
- 	$(CC) $(UCFLAGS) -c adler32.c crc32.c deflate.c inffast.c inflate.c inftrees.c trees.c zutil.c gzlib.c gzread.c; \
- 	ar rcs ../libz.a adler32.o crc32.o deflate.o inffast.o inflate.o inftrees.o trees.o zutil.o gzlib.o gzread.o
--libpng:
--	cp pngusr.h libpng/pngusr.h
--	make -C libpng/ -f scripts/makefile.linux-opt CC="$(CC)" CFLAGS="$(UCFLAGS) -DPNG_USER_CONFIG -Wno-macro-redefined" libpng.a
- mozjpeg:
- 	cd mozjpeg/; \
- 	export CC="$(CC)"; \
-diff --git a/src/optipng/CMakeLists.txt b/src/optipng/CMakeLists.txt
-index 1037a20..3c751e9 100644
---- a/src/optipng/CMakeLists.txt
-+++ b/src/optipng/CMakeLists.txt
-@@ -16,16 +16,14 @@ add_library(optipng
- add_library(optipng::optipng ALIAS optipng)
- 
- #make sure that we are using custom zlib and custom libpng options
--set(PNG_BUILD_ZLIB ON CACHE BOOL "use custom zlib within libpng" FORCE)
- set(ZLIB_INCLUDE_DIR ${CMAKE_CURRENT_SOURCE_DIR}/../zlib/ CACHE FILEPATH "custom zlib directory" FORCE)
- if(NOT WIN32)
- 	add_compile_options(-Wno-macro-redefined)
- endif()
- add_compile_definitions(PNG_USER_CONFIG)
- 
--add_subdirectory(../libpng libpng EXCLUDE_FROM_ALL)
- target_link_libraries(optipng
--	png_static)
-+	png)
- 
- # libpng generates some header files that we need to be able to include
- target_include_directories(optipng
-diff --git a/src/optipng/image.h b/src/optipng/image.h
-index c439f84..8255fa0 100755
---- a/src/optipng/image.h
-+++ b/src/optipng/image.h
-@@ -13,7 +13,7 @@
- #ifndef OPNGCORE_IMAGE_H
- #define OPNGCORE_IMAGE_H
- 
--#include "../libpng/png.h"
-+#include <png.h>
- 
- #ifdef __cplusplus
- extern "C" {
-diff --git a/src/optipng/opngreduc/opngreduc.h b/src/optipng/opngreduc/opngreduc.h
-index a7e6553..06ef956 100755
---- a/src/optipng/opngreduc/opngreduc.h
-+++ b/src/optipng/opngreduc/opngreduc.h
-@@ -13,7 +13,7 @@
- 
- #include <stdbool.h>
- 
--#include "../../libpng/png.h"
-+#include <png.h>
- 
- 
- #ifdef __cplusplus
-diff --git a/src/optipng/trans.h b/src/optipng/trans.h
-index a2f7f3e..c0e8dc4 100755
---- a/src/optipng/trans.h
-+++ b/src/optipng/trans.h
-@@ -13,7 +13,7 @@
- #ifndef OPNGTRANS_TRANS_H
- #define OPNGTRANS_TRANS_H
- 
--#include "../libpng/png.h"
-+#include <png.h>
- 
- #ifdef __cplusplus
- extern "C" {
