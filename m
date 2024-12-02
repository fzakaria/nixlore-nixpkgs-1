From: "ruben" <ruben.cano96@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raylib: 5.0 -> 5.5
Date: Mon, 02 Dec 2024 11:42:13 +0000
Message-ID: <361060.patch.57fa2a6f9f53@nixpkgs.nixlore.dev>
In-Reply-To: <361060@nixpkgs.nixlore.dev>
References: <361060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361060/commits/57fa2a6f9f53c0e45b20ab39afe2b7a1566fa64e
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raylib/package.nix            | 15 +----
 .../raylib-python-cffi/default.nix            | 13 +---
 .../raylib-python-cffi/fix_macos_raylib.patch | 11 ----
 .../fix_pyray_builder.patch                   | 61 -------------------
 4 files changed, 4 insertions(+), 96 deletions(-)
 delete mode 100644 pkgs/development/python-modules/raylib-python-cffi/fix_macos_raylib.patch
 delete mode 100644 pkgs/development/python-modules/raylib-python-cffi/fix_pyray_builder.patch

diff --git a/pkgs/by-name/ra/raylib/package.nix b/pkgs/by-name/ra/raylib/package.nix
index 086d6ae60c82..ccfd07826c1a 100644
--- a/pkgs/by-name/ra/raylib/package.nix
+++ b/pkgs/by-name/ra/raylib/package.nix
@@ -26,13 +26,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "raylib";
-  version = "5.0";
+  version = "5.5";
 
   src = fetchFromGitHub {
     owner = "raysan5";
     repo = "raylib";
     rev = finalAttrs.version;
-    hash = "sha256-gEstNs3huQ1uikVXOW4uoYnIDr5l8O9jgZRTX1mkRww=";
+    hash = "sha256-J99i4z4JF7d6mJNuJIB0rHNDhXJ5AEkG0eBvvuBLHrY=";
   };
 
   nativeBuildInputs = [
@@ -58,17 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests = { inherit raylib-games; };
 
-  patches = [
-    # Patch version in CMakeLists.txt to 5.0.0
-    # The library author doesn't use cmake, so when updating this package please
-    # check that the resulting library extension matches the package version
-    # and remove/update this patch
-    (fetchpatch {
-      url = "https://github.com/raysan5/raylib/commit/032cc497ca5aaca862dc926a93c2a45ed8017737.patch";
-      hash = "sha256-qsX5AwyQaGoRsbdszOO7tUF9dR+AkEFi4ebNkBVHNEY=";
-    })
-  ];
-
   # fix libasound.so/libpulse.so not being found
   appendRunpaths = lib.optionals stdenv.hostPlatform.isLinux [
     (lib.makeLibraryPath (lib.optional alsaSupport alsa-lib ++ lib.optional pulseSupport libpulseaudio))
diff --git a/pkgs/development/python-modules/raylib-python-cffi/default.nix b/pkgs/development/python-modules/raylib-python-cffi/default.nix
index eaaa13c96cb3..5e1fba999523 100644
--- a/pkgs/development/python-modules/raylib-python-cffi/default.nix
+++ b/pkgs/development/python-modules/raylib-python-cffi/default.nix
@@ -26,28 +26,19 @@ let
 in
 buildPythonPackage rec {
   pname = "raylib-python-cffi";
-  version = "5.0.0.3";
+  version = "5.5.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "electronstudio";
     repo = "raylib-python-cffi";
     rev = "refs/tags/v${version}";
-    hash = "sha256-R/w39zYkoOF5JqHDyqVIdON9yXFo2PeosyEQZOd4aYo=";
+    hash = "sha256-Ls+9+iByGQJQJdJiW4WOmKPGbrWJDisXZ1ZYqvAj+3o=";
   };
 
   build-system = [ setuptools ];
   dependencies = [ cffi ];
 
-  patches = [
-    # This patch fixes to the builder script function to call pkg-config
-    # using the library name rather than searching only through raylib
-    ./fix_pyray_builder.patch
-
-    # use get_lib_flags() instead of linking to libraylib.a directly
-    ./fix_macos_raylib.patch
-  ];
-
   nativeBuildInputs = [
     pkg-config
     gcc
diff --git a/pkgs/development/python-modules/raylib-python-cffi/fix_macos_raylib.patch b/pkgs/development/python-modules/raylib-python-cffi/fix_macos_raylib.patch
deleted file mode 100644
index be2f41a3720c..000000000000
--- a/pkgs/development/python-modules/raylib-python-cffi/fix_macos_raylib.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/raylib/build.py
-+++ b/raylib/build.py
-@@ -158,7 +158,7 @@ def build_unix():
-
-     if platform.system() == "Darwin":
-         print("BUILDING FOR MAC")
--        extra_link_args = [get_the_lib_path() + '/libraylib.a', '-framework', 'OpenGL', '-framework', 'Cocoa',
-+        extra_link_args = get_lib_flags() + ['-framework', 'OpenGL', '-framework', 'Cocoa',
-                            '-framework', 'IOKit', '-framework', 'CoreFoundation', '-framework',
-                            'CoreVideo']
-         libraries = []
diff --git a/pkgs/development/python-modules/raylib-python-cffi/fix_pyray_builder.patch b/pkgs/development/python-modules/raylib-python-cffi/fix_pyray_builder.patch
deleted file mode 100644
index 0d167e2b0795..000000000000
--- a/pkgs/development/python-modules/raylib-python-cffi/fix_pyray_builder.patch
+++ /dev/null
@@ -1,61 +0,0 @@
---- a/raylib/build.py	2024-05-18 18:36:26.911488056 +0200
-+++ b/raylib/build.py	2024-05-18 18:40:04.770587090 +0200
-@@ -32,8 +32,8 @@
-     return subprocess.run(['pkg-config', '--exists', 'raylib'], text=True, stdout=subprocess.PIPE).returncode == 0
- 
- 
--def get_the_include_path():
--    return subprocess.run(['pkg-config', '--variable=includedir', 'raylib'], text=True,
-+def get_the_include_path(libname):
-+    return subprocess.run(['pkg-config', '--variable=includedir', libname], text=True,
-                           stdout=subprocess.PIPE).stdout.strip()
- 
- 
-@@ -106,9 +106,9 @@
-     if not check_raylib_installed():
-         raise Exception("ERROR: raylib not found by pkg-config.  Please install pkg-config and Raylib.")
- 
--    raylib_h = get_the_include_path() + "/raylib.h"
--    rlgl_h = get_the_include_path() + "/rlgl.h"
--    raymath_h = get_the_include_path() + "/raymath.h"
-+    raylib_h = get_the_include_path("raylib") + "/raylib.h"
-+    rlgl_h = get_the_include_path("raylib") + "/rlgl.h"
-+    raymath_h = get_the_include_path("raylib") + "/raymath.h"
- 
-     if not os.path.isfile(raylib_h):
-         raise Exception("ERROR: " + raylib_h + " not found.  Please install Raylib.")
-@@ -125,13 +125,13 @@
-     #include "raymath.h"
-     """
- 
--    glfw3_h = get_the_include_path() + "/GLFW/glfw3.h"
-+    glfw3_h = get_the_include_path("glfw3") + "/GLFW/glfw3.h"
-     if check_header_exists(glfw3_h):
-         ffi_includes += """
-         #include "GLFW/glfw3.h"
-         """
- 
--    raygui_h = get_the_include_path() + "/raygui.h"
-+    raygui_h = get_the_include_path("raygui") + "/raygui.h"
-     if check_header_exists(raygui_h):
-         ffi_includes += """
-         #define RAYGUI_IMPLEMENTATION
-@@ -139,7 +139,7 @@
-         #include "raygui.h"
-         """
- 
--    physac_h = get_the_include_path() + "/physac.h"
-+    physac_h = get_the_include_path("physac") + "/physac.h"
-     if check_header_exists(physac_h):
-         ffi_includes += """
-         #define PHYSAC_IMPLEMENTATION
-@@ -172,7 +172,7 @@
- 
-     ffibuilder.set_source("raylib._raylib_cffi",
-                           ffi_includes,
--                          include_dirs=[get_the_include_path()],
-+                          include_dirs=[get_the_include_path("libffi")],
-                           extra_link_args=extra_link_args,
-                           extra_compile_args=extra_compile_args,
-                           libraries=libraries)
-
