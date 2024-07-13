From: "Alice Carroll" <git@alice-carroll.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] clipper2: migrate to pkgs/by-name
Date: Sat, 13 Jul 2024 15:00:09 +0000
Message-ID: <326844.patch.3c2a374da2bb@nixpkgs.nixlore.dev>
In-Reply-To: <326844@nixpkgs.nixlore.dev>
References: <326844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326844/commits/3c2a374da2bbb8e67b0b25f324cf617f78dd7644
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cl/clipper2/0001-fix-pc-paths.patch       | 14 ++++++
 pkgs/by-name/cl/clipper2/package.nix          | 45 +++++++++++++++++++
 .../clipper2/0001-fix-pc-paths.patch          | 14 ------
 .../libraries/clipper2/default.nix            | 45 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 59 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/by-name/cl/clipper2/0001-fix-pc-paths.patch
 create mode 100644 pkgs/by-name/cl/clipper2/package.nix
 delete mode 100644 pkgs/development/libraries/clipper2/0001-fix-pc-paths.patch
 delete mode 100644 pkgs/development/libraries/clipper2/default.nix

diff --git a/pkgs/by-name/cl/clipper2/0001-fix-pc-paths.patch b/pkgs/by-name/cl/clipper2/0001-fix-pc-paths.patch
new file mode 100644
index 000000000000..93407d5f9ff6
--- /dev/null
+++ b/pkgs/by-name/cl/clipper2/0001-fix-pc-paths.patch
@@ -0,0 +1,14 @@
+diff --git a/Clipper2.pc.cmakein b/Clipper2.pc.cmakein
+index 5632c93..0a5d6ba 100644
+--- a/Clipper2.pc.cmakein
++++ b/Clipper2.pc.cmakein
+@@ -1,7 +1,7 @@
+ prefix=@CMAKE_INSTALL_PREFIX@
+ exec_prefix=${prefix}
+-libdir=${prefix}/@CMAKE_INSTALL_LIBDIR@
+-includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
++libdir=@CMAKE_INSTALL_FULL_LIBDIR@
++includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@
+
+ Name: Clipper2@PCFILE_LIB_SUFFIX@
+ Description: A Polygon Clipping and Offsetting library in C++
diff --git a/pkgs/by-name/cl/clipper2/package.nix b/pkgs/by-name/cl/clipper2/package.nix
new file mode 100644
index 000000000000..ea3383871433
--- /dev/null
+++ b/pkgs/by-name/cl/clipper2/package.nix
@@ -0,0 +1,45 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+}:
+
+stdenv.mkDerivation rec {
+  pname = "clipper2";
+  version = "1.4.0";
+
+  src = fetchFromGitHub {
+    owner = "AngusJohnson";
+    repo = "Clipper2";
+    rev = "Clipper2_${version}";
+    sha256 = "sha256-ASL9uKkXsWyIbD1qaKEL7gf/JuCqzZQZSKHwLT5dKJU=";
+  };
+
+  sourceRoot = "${src.name}/CPP";
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  cmakeFlags = [
+    "-DCLIPPER2_EXAMPLES=OFF"
+    "-DCLIPPER2_TESTS=OFF"
+    "-DBUILD_SHARED_LIBS=ON"
+  ];
+
+  patches = [
+    ./0001-fix-pc-paths.patch
+  ];
+
+  meta = {
+    description = "Polygon Clipping and Offsetting - C++ Only";
+    longDescription = ''
+      The Clipper2 library performs intersection, union, difference and XOR boolean operations on both simple and
+      complex polygons. It also performs polygon offsetting.
+    '';
+    homepage = "https://github.com/AngusJohnson/Clipper2";
+    license = lib.licenses.boost;
+    maintainers = [ lib.maintainers.cadkin ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/development/libraries/clipper2/0001-fix-pc-paths.patch b/pkgs/development/libraries/clipper2/0001-fix-pc-paths.patch
deleted file mode 100644
index 93407d5f9ff6..000000000000
--- a/pkgs/development/libraries/clipper2/0001-fix-pc-paths.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/Clipper2.pc.cmakein b/Clipper2.pc.cmakein
-index 5632c93..0a5d6ba 100644
---- a/Clipper2.pc.cmakein
-+++ b/Clipper2.pc.cmakein
-@@ -1,7 +1,7 @@
- prefix=@CMAKE_INSTALL_PREFIX@
- exec_prefix=${prefix}
--libdir=${prefix}/@CMAKE_INSTALL_LIBDIR@
--includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
-+libdir=@CMAKE_INSTALL_FULL_LIBDIR@
-+includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@
-
- Name: Clipper2@PCFILE_LIB_SUFFIX@
- Description: A Polygon Clipping and Offsetting library in C++
diff --git a/pkgs/development/libraries/clipper2/default.nix b/pkgs/development/libraries/clipper2/default.nix
deleted file mode 100644
index ea3383871433..000000000000
--- a/pkgs/development/libraries/clipper2/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-}:
-
-stdenv.mkDerivation rec {
-  pname = "clipper2";
-  version = "1.4.0";
-
-  src = fetchFromGitHub {
-    owner = "AngusJohnson";
-    repo = "Clipper2";
-    rev = "Clipper2_${version}";
-    sha256 = "sha256-ASL9uKkXsWyIbD1qaKEL7gf/JuCqzZQZSKHwLT5dKJU=";
-  };
-
-  sourceRoot = "${src.name}/CPP";
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  cmakeFlags = [
-    "-DCLIPPER2_EXAMPLES=OFF"
-    "-DCLIPPER2_TESTS=OFF"
-    "-DBUILD_SHARED_LIBS=ON"
-  ];
-
-  patches = [
-    ./0001-fix-pc-paths.patch
-  ];
-
-  meta = {
-    description = "Polygon Clipping and Offsetting - C++ Only";
-    longDescription = ''
-      The Clipper2 library performs intersection, union, difference and XOR boolean operations on both simple and
-      complex polygons. It also performs polygon offsetting.
-    '';
-    homepage = "https://github.com/AngusJohnson/Clipper2";
-    license = lib.licenses.boost;
-    maintainers = [ lib.maintainers.cadkin ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cfe1b3d7c7e1..1a68c4eb1449 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20080,8 +20080,6 @@ with pkgs;
 
   clipper = callPackage ../development/libraries/clipper { };
 
-  clipper2 = callPackage ../development/libraries/clipper2 { };
-
   cln = callPackage ../development/libraries/cln { };
 
   clucene_core_2 = callPackage ../development/libraries/clucene-core/2.x.nix { };
