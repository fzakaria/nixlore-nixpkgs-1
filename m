From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libical: 3.0.18 -> 3.0.19
Date: Fri, 21 Mar 2025 13:39:44 +0000
Message-ID: <391868.patch.4dae7a96dc9e@nixpkgs.nixlore.dev>
In-Reply-To: <391868@nixpkgs.nixlore.dev>
References: <391868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391868/commits/4dae7a96dc9e2c4c518d2ecfd20c40d323f7e857
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4a2271743367814d072f955bde2406925658cd8d)
---
 pkgs/by-name/li/libical/fix-cmake.patch | 30 +++++++++++++++++++++++++
 pkgs/by-name/li/libical/package.nix     | 20 +++++++----------
 2 files changed, 38 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/by-name/li/libical/fix-cmake.patch

diff --git a/pkgs/by-name/li/libical/fix-cmake.patch b/pkgs/by-name/li/libical/fix-cmake.patch
new file mode 100644
index 000000000000..f0e3d002feb7
--- /dev/null
+++ b/pkgs/by-name/li/libical/fix-cmake.patch
@@ -0,0 +1,30 @@
+diff --git a/src/test/libical-glib/CMakeLists.txt b/src/test/libical-glib/CMakeLists.txt
+index 01a0894a1..d7d2af5bb 100644
+--- a/src/test/libical-glib/CMakeLists.txt
++++ b/src/test/libical-glib/CMakeLists.txt
+@@ -36,19 +36,19 @@ list(
+ 
+ if(PYTHON3)
+   set(GI_TYPELIB_PATH_STR "${PROJECT_BINARY_DIR}/src/libical-glib")
+-  if(DEFINED GI_TYPELIB_PATH)
+-    if($ENV{GI_TYPELIB_PATH})
++  if(DEFINED ENV{GI_TYPELIB_PATH})
++    if(NOT ENV{GI_TYPELIB_PATH} STREQUAL "")
+       set(GI_TYPELIB_PATH_STR "${GI_TYPELIB_PATH_STR}:$ENV{GI_TYPELIB_PATH}")
+     endif()
+   endif()
+   set(LIBRARY_PATH_STR "${LIBRARY_OUTPUT_PATH}")
+-  if(DEFINED LD_LIBRARY_PATH)
+-    if($ENV{LD_LIBRARY_PATH})
++  if(DEFINED ENV{LD_LIBRARY_PATH})
++    if(NOT ENV{LD_LIBRARY_PATH} STREQUAL "")
+       set(LIBRARY_PATH_STR "${LIBRARY_PATH_STR}:$ENV{LD_LIBRARY_PATH}")
+     endif()
+   endif()
+-  if(DEFINED DYLD_LIBRARY_PATH)
+-    if($ENV{DYLD_LIBRARY_PATH})
++  if(DEFINED ENV{DYLD_LIBRARY_PATH})
++    if(NOT ENV{DYLD_LIBRARY_PATH} STREQUAL "")
+       set(LIBRARY_PATH_STR "${LIBRARY_PATH_STR}:$ENV{DYLD_LIBRARY_PATH}")
+     endif()
+   endif()
diff --git a/pkgs/by-name/li/libical/package.nix b/pkgs/by-name/li/libical/package.nix
index ef92eddd1011..b3f5a63ab6f1 100644
--- a/pkgs/by-name/li/libical/package.nix
+++ b/pkgs/by-name/li/libical/package.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libical";
-  version = "3.0.18";
+  version = "3.0.19";
 
   outputs = [
     "out"
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
     owner = "libical";
     repo = "libical";
     rev = "v${version}";
-    sha256 = "sha256-32FNnCybXO67Vtg1LM6miJUaK+r0mlfjxgLQg1LD8Es=";
+    sha256 = "sha256-ZJXxi1LOZyEpgdcmoK0pe5IA3+l9WY0zLu6Ttzy1QSc=";
   };
 
   strictDeps = true;
@@ -91,18 +91,14 @@ stdenv.mkDerivation rec {
     # Will appear in 3.1.0
     # https://github.com/libical/libical/issues/350
     ./respect-env-tzdir.patch
-  ];
 
-  postPatch = ''
-    # Fix typo in test env setup
-    # https://github.com/libical/libical/commit/03c02ced21494413920744a400c638b0cb5d493f
-    substituteInPlace src/test/libical-glib/CMakeLists.txt \
-      --replace-fail "''${CMAKE_BINARY_DIR}/src/libical-glib;\$ENV{GI_TYPELIB_PATH}" "''${CMAKE_BINARY_DIR}/src/libical-glib:\$ENV{GI_TYPELIB_PATH}" \
-      --replace-fail "''${LIBRARY_OUTPUT_PATH};\$ENV{LD_LIBRARY_PATH}" "''${LIBRARY_OUTPUT_PATH}:\$ENV{LD_LIBRARY_PATH}"
-  '';
+    # CMake setup fix for tests
+    # Submitted upstream: https://github.com/libical/libical/pull/885
+    # FIXME: remove when merged
+    ./fix-cmake.patch
+  ];
 
-  # Using install check so we do not have to manually set
-  # LD_LIBRARY_PATH and GI_TYPELIB_PATH variables
+  # Using install check so we do not have to manually set GI_TYPELIB_PATH
   # Musl does not support TZDIR.
   doInstallCheck = !stdenv.hostPlatform.isMusl;
   enableParallelChecking = false;
