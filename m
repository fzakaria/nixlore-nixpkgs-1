From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] oggvideotools: fix compilation with clang
Date: Tue, 19 Nov 2024 02:47:21 +0000
Message-ID: <357139.patch.be3e317b79e2@nixpkgs.nixlore.dev>
In-Reply-To: <357139@nixpkgs.nixlore.dev>
References: <357139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357139/commits/be3e317b79e2b2cdfd94fc5769217bd84cc42946
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/og/oggvideotools/fix-clang.patch | 10 ++++++++++
 pkgs/by-name/og/oggvideotools/package.nix     | 20 +++++++++++++++----
 pkgs/tools/misc/diffoscope/default.nix        |  3 +--
 3 files changed, 27 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/og/oggvideotools/fix-clang.patch

diff --git a/pkgs/by-name/og/oggvideotools/fix-clang.patch b/pkgs/by-name/og/oggvideotools/fix-clang.patch
new file mode 100644
index 000000000000..4cb4ab96fb69
--- /dev/null
+++ b/pkgs/by-name/og/oggvideotools/fix-clang.patch
@@ -0,0 +1,10 @@
+--- a/src/effect/pictureBlend.cpp	2016-09-05 04:35:14
++++ b/src/effect/pictureBlend.cpp	2024-11-18 21:36:26
+@@ -11,6 +11,7 @@
+ //
+ #include "pictureBlend.h"
+ #include "exception.h"
++#include <string>
+ 
+ PictureBlend::PictureBlend()
+ {
diff --git a/pkgs/by-name/og/oggvideotools/package.nix b/pkgs/by-name/og/oggvideotools/package.nix
index 004fb3579253..f13ca8a6d4b2 100644
--- a/pkgs/by-name/og/oggvideotools/package.nix
+++ b/pkgs/by-name/og/oggvideotools/package.nix
@@ -27,13 +27,29 @@ stdenv.mkDerivation rec {
       # svn patch, rely on prefix added by fetchpatch:
       extraPrefix = "";
     })
+
+    # Fixes compilation on Clang:
+    # src/effect/pictureBlend.cpp:28:11: error: no matching conversion for functional-style cast from 'const char[39]' to 'OggException'
+    #
+    # For some reason this is required on Clang but not GCC, most other files have string.h included via other headers anyways.
+    ./fix-clang.patch
   ];
 
   postPatch = ''
     # Don't disable optimisations
     substituteInPlace CMakeLists.txt --replace " -O0 " ""
+
+    # Remove hardcoding of -std= to fix builds on Clang (which doesn't like -std=
+    # being passed when compiling C), because I can't figure out this CMake
+    # (It should be as simple as adding target_compile_features, but no, since they
+    # don't actually define a target?)
+    substituteInPlace CMakeLists.txt --replace-fail " --std=c++0x" ""
   '';
 
+  cmakeFlags = [
+    "-DCMAKE_CXX_FLAGS=-std=c++0x"
+  ];
+
   nativeBuildInputs = [ cmake pkg-config ];
 
   buildInputs = [ boost gd libogg libtheora libvorbis ];
@@ -43,9 +59,5 @@ stdenv.mkDerivation rec {
     homepage = "http://www.streamnik.de/oggvideotools.html";
     license = licenses.gpl2Only;
     maintainers = [ ];
-    # Compilation error on Darwin:
-    # error: invalid argument '--std=c++0x' not allowed with 'C'
-    # make[2]: *** [src/libresample/CMakeFiles/resample.dir/build.make:76: src/libresample/CMakeFiles/resample.dir/filterkit.c.o] Error 1
-    broken = stdenv.hostPlatform.isDarwin;
   };
 }
diff --git a/pkgs/tools/misc/diffoscope/default.nix b/pkgs/tools/misc/diffoscope/default.nix
index 31f8c6b2c8e4..5b431b712ff3 100644
--- a/pkgs/tools/misc/diffoscope/default.nix
+++ b/pkgs/tools/misc/diffoscope/default.nix
@@ -224,6 +224,7 @@ python.pkgs.buildPythonApplication rec {
         mono
         ocaml
         odt2txt
+        oggvideotools
         openssh
         pdftk
         poppler_utils
@@ -244,8 +245,6 @@ python.pkgs.buildPythonApplication rec {
         r2pipe
         # docx2txt, nixpkgs packages another project named the same, which does not work
       ])
-      # oggvideotools is broken on Darwin, please put it back when it will be fixed?
-      ++ lib.optionals stdenv.hostPlatform.isLinux [ oggvideotools ]
       # This doesn't work on aarch64-darwin
       ++ lib.optionals (stdenv.hostPlatform.system != "aarch64-darwin") [ gnumeric ]
     )
