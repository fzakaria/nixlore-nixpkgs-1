From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] febio: move to `pkgs/by-name`
Date: Fri, 02 Aug 2024 22:18:56 +0000
Message-ID: <331864.patch.ab44c335e01a@nixpkgs.nixlore.dev>
In-Reply-To: <331864@nixpkgs.nixlore.dev>
References: <331864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331864/commits/ab44c335e01af55612b5d70caef5b66cc23955a9
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/febio/fix-cmake.patch         | 26 ++++++++
 pkgs/by-name/fe/febio/package.nix             | 61 +++++++++++++++++++
 pkgs/development/libraries/febio/default.nix  | 61 -------------------
 .../libraries/febio/fix-cmake.patch           | 26 --------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 87 insertions(+), 89 deletions(-)
 create mode 100644 pkgs/by-name/fe/febio/fix-cmake.patch
 create mode 100644 pkgs/by-name/fe/febio/package.nix
 delete mode 100644 pkgs/development/libraries/febio/default.nix
 delete mode 100644 pkgs/development/libraries/febio/fix-cmake.patch

diff --git a/pkgs/by-name/fe/febio/fix-cmake.patch b/pkgs/by-name/fe/febio/fix-cmake.patch
new file mode 100644
index 000000000000..456179ca8364
--- /dev/null
+++ b/pkgs/by-name/fe/febio/fix-cmake.patch
@@ -0,0 +1,26 @@
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -47,7 +47,7 @@ function(findLib libName libDir libOut)
+         find_library(TEMP NAMES ${libName}.lib ${ARGV3}.lib ${ARGV4}.lib ${ARGV5}.lib ${ARGV6}.lib
+             PATHS ${${libDir}} NO_DEFAULT_PATH)
+     else()
+-        find_library(TEMP NAMES lib${libName}.a lib${ARGV3}.a lib${ARGV4}.a lib${ARGV5}.a lib${ARGV6}.a
++        find_library(TEMP NAMES lib${libName}.a lib${ARGV3}.a lib${ARGV4}.a lib${ARGV5}.a lib${ARGV6}.a lib${libName}@so@ lib${ARGV3}@so@ lib${ARGV4}@so@ lib${ARGV5}@so@ lib${ARGV6}@so@
+             PATHS ${${libDir}} NO_DEFAULT_PATH)
+     endif()
+     
+diff --git a/FindDependencies.cmake b/FindDependencies.cmake
+index 2d644005f..7261ba923 100644
+--- a/FindDependencies.cmake
++++ b/FindDependencies.cmake
+@@ -46,8 +46,8 @@ if(MKLROOT)
+             NO_DEFAULT_PATH)
+             
+         find_library(MKL_OMP_LIB 
+-            NAMES iomp5 iomp5md libiomp5md.lib
+-            PATHS ${MKLROOT}/../lib ${MKLROOT}/../compiler/lib
++            NAMES libiomp5@so@ libiomp5 iomp5 iomp5md libiomp5md.lib
++            PATHS ${MKLROOT}/lib ${MKLROOT}/../lib ${MKLROOT}/../compiler/lib
+             PATH_SUFFIXES "intel64" "intel32"
+             NO_DEFAULT_PATH
+             DOC "MKL OMP Library")
diff --git a/pkgs/by-name/fe/febio/package.nix b/pkgs/by-name/fe/febio/package.nix
new file mode 100644
index 000000000000..d0c54b8b157d
--- /dev/null
+++ b/pkgs/by-name/fe/febio/package.nix
@@ -0,0 +1,61 @@
+{ lib, stdenv, fetchFromGitHub, cmake, boost, eigen, libxml2, mpi, python3
+, mklSupport ? true, mkl
+, substituteAll
+}:
+
+stdenv.mkDerivation rec {
+  pname = "FEBio";
+  version = "3.6";
+
+  src = fetchFromGitHub {
+    owner = "febiosoftware";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "187s4lyzr806xla3smq3lsvj3f6wxlhfkban89w0fnyfmfb8w9am";
+  };
+
+  patches = [
+    (substituteAll {
+      src = ./fix-cmake.patch;  # cannot find mkl libraries without this
+      so = stdenv.hostPlatform.extensions.sharedLibrary;
+    })
+  ];
+
+  cmakeFlags = lib.optional mklSupport "-DUSE_MKL=On"
+    ++ lib.optional mklSupport "-DMKLROOT=${mkl}"
+  ;
+
+  env.CXXFLAGS = lib.optionalString stdenv.isLinux "-include cstring";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/include
+    cp -R lib bin $out/
+    cp -R ../FECore \
+      ../FEBioFluid \
+      ../FEBioLib \
+      ../FEBioMech \
+      ../FEBioMix \
+      ../FEBioOpt \
+      ../FEBioPlot \
+      ../FEBioXML \
+      ../NumCore \
+      $out/include
+
+    runHook postInstall
+  '';
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ boost eigen libxml2 mpi python3 python3.pkgs.numpy ]
+   ++ lib.optional mklSupport mkl
+  ;
+
+  meta = {
+    description = "FEBio Suite Solver";
+    license = with lib.licenses; [ mit ];
+    homepage = "https://febio.org/";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ Scriptkiddi ];
+  };
+}
diff --git a/pkgs/development/libraries/febio/default.nix b/pkgs/development/libraries/febio/default.nix
deleted file mode 100644
index d0c54b8b157d..000000000000
--- a/pkgs/development/libraries/febio/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, cmake, boost, eigen, libxml2, mpi, python3
-, mklSupport ? true, mkl
-, substituteAll
-}:
-
-stdenv.mkDerivation rec {
-  pname = "FEBio";
-  version = "3.6";
-
-  src = fetchFromGitHub {
-    owner = "febiosoftware";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "187s4lyzr806xla3smq3lsvj3f6wxlhfkban89w0fnyfmfb8w9am";
-  };
-
-  patches = [
-    (substituteAll {
-      src = ./fix-cmake.patch;  # cannot find mkl libraries without this
-      so = stdenv.hostPlatform.extensions.sharedLibrary;
-    })
-  ];
-
-  cmakeFlags = lib.optional mklSupport "-DUSE_MKL=On"
-    ++ lib.optional mklSupport "-DMKLROOT=${mkl}"
-  ;
-
-  env.CXXFLAGS = lib.optionalString stdenv.isLinux "-include cstring";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/include
-    cp -R lib bin $out/
-    cp -R ../FECore \
-      ../FEBioFluid \
-      ../FEBioLib \
-      ../FEBioMech \
-      ../FEBioMix \
-      ../FEBioOpt \
-      ../FEBioPlot \
-      ../FEBioXML \
-      ../NumCore \
-      $out/include
-
-    runHook postInstall
-  '';
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ boost eigen libxml2 mpi python3 python3.pkgs.numpy ]
-   ++ lib.optional mklSupport mkl
-  ;
-
-  meta = {
-    description = "FEBio Suite Solver";
-    license = with lib.licenses; [ mit ];
-    homepage = "https://febio.org/";
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ Scriptkiddi ];
-  };
-}
diff --git a/pkgs/development/libraries/febio/fix-cmake.patch b/pkgs/development/libraries/febio/fix-cmake.patch
deleted file mode 100644
index 456179ca8364..000000000000
--- a/pkgs/development/libraries/febio/fix-cmake.patch
+++ /dev/null
@@ -1,26 +0,0 @@
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -47,7 +47,7 @@ function(findLib libName libDir libOut)
-         find_library(TEMP NAMES ${libName}.lib ${ARGV3}.lib ${ARGV4}.lib ${ARGV5}.lib ${ARGV6}.lib
-             PATHS ${${libDir}} NO_DEFAULT_PATH)
-     else()
--        find_library(TEMP NAMES lib${libName}.a lib${ARGV3}.a lib${ARGV4}.a lib${ARGV5}.a lib${ARGV6}.a
-+        find_library(TEMP NAMES lib${libName}.a lib${ARGV3}.a lib${ARGV4}.a lib${ARGV5}.a lib${ARGV6}.a lib${libName}@so@ lib${ARGV3}@so@ lib${ARGV4}@so@ lib${ARGV5}@so@ lib${ARGV6}@so@
-             PATHS ${${libDir}} NO_DEFAULT_PATH)
-     endif()
-     
-diff --git a/FindDependencies.cmake b/FindDependencies.cmake
-index 2d644005f..7261ba923 100644
---- a/FindDependencies.cmake
-+++ b/FindDependencies.cmake
-@@ -46,8 +46,8 @@ if(MKLROOT)
-             NO_DEFAULT_PATH)
-             
-         find_library(MKL_OMP_LIB 
--            NAMES iomp5 iomp5md libiomp5md.lib
--            PATHS ${MKLROOT}/../lib ${MKLROOT}/../compiler/lib
-+            NAMES libiomp5@so@ libiomp5 iomp5 iomp5md libiomp5md.lib
-+            PATHS ${MKLROOT}/lib ${MKLROOT}/../lib ${MKLROOT}/../compiler/lib
-             PATH_SUFFIXES "intel64" "intel32"
-             NO_DEFAULT_PATH
-             DOC "MKL OMP Library")
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6a87b68828c0..141c40411ef7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20249,8 +20249,6 @@ with pkgs;
 
   fcl = callPackage ../development/libraries/fcl { };
 
-  febio = callPackage ../development/libraries/febio { };
-
   ffcast = callPackage ../tools/X11/ffcast { };
 
   fflas-ffpack = callPackage ../development/libraries/fflas-ffpack { };
