From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] hdf5: remove reference to gcc wrapper
Date: Sat, 12 Dec 2026 15:19:16 +0000
Message-ID: <601400.patch.e94f1ad84ef3@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/e94f1ad84ef3f768e2c8c384871bf0a3aaed6d82
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151916.7MVon-D5bzJe9uFqTn24R7TSMTkAKKnNxiYdD_QnYws@z>

---
 pkgs/by-name/hd/hdf5/package.nix              |  5 ++
 pkgs/by-name/hd/hdf5/reproducible-build.patch | 60 ++++++++++++++++++-
 2 files changed, 62 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hd/hdf5/package.nix b/pkgs/by-name/hd/hdf5/package.nix
index 87a20ace6019..1f42733f6a43 100644
--- a/pkgs/by-name/hd/hdf5/package.nix
+++ b/pkgs/by-name/hd/hdf5/package.nix
@@ -200,6 +200,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  postInstall = ''
+    moveToOutput "bin/h5cc" "''${!outputDev}"
+    moveToOutput "bin/h5c++" "''${!outputDev}"
+  '';
+
   meta = {
     description = "Data model, library, and file format for storing and managing data";
     longDescription = ''
diff --git a/pkgs/by-name/hd/hdf5/reproducible-build.patch b/pkgs/by-name/hd/hdf5/reproducible-build.patch
index a36dad7d602e..4fef32d5f67c 100644
--- a/pkgs/by-name/hd/hdf5/reproducible-build.patch
+++ b/pkgs/by-name/hd/hdf5/reproducible-build.patch
@@ -1,5 +1,5 @@
 diff --git a/src/H5build_settings.cmake.c.in b/src/H5build_settings.cmake.c.in
-index abd9737cb6..c46bc65a10 100644
+index 69f36b5..fcb0946 100644
 --- a/src/H5build_settings.cmake.c.in
 +++ b/src/H5build_settings.cmake.c.in
 @@ -23,7 +23,7 @@ const char H5build_settings[]=
@@ -11,8 +11,35 @@ index abd9737cb6..c46bc65a10 100644
      "              Uname information: @CMAKE_SYSTEM_NAME@\n"
      "                       Byte sex: @BYTESEX@\n"
      "             Installation point: @CMAKE_INSTALL_PREFIX@\n"
+@@ -44,14 +44,14 @@ const char H5build_settings[]=
+     "                     H5_LDFLAGS: @H5_LDFLAGS@\n"
+     "                     AM_LDFLAGS: @AM_LDFLAGS@\n"
+     "                Extra libraries: @LINK_LIBS_SETTINGS@\n"
+-    "                       Archiver: @CMAKE_AR@\n"
++    "                       Archiver: \n"
+     "                       AR_FLAGS: \n"
+-    "                         Ranlib: @CMAKE_RANLIB@\n"
++    "                         Ranlib: \n"
+     "\n"
+     "Languages:\n"
+     "----------\n"
+     "                              C: YES\n"
+-    "                     C Compiler: @CMAKE_C_COMPILER@ @CMAKE_C_COMPILER_VERSION@\n"
++    "                     C Compiler: \n"
+     "                       CPPFLAGS: @CPPFLAGS@\n"
+     "                    H5_CPPFLAGS: @H5_CPPFLAGS@\n"
+     "                    AM_CPPFLAGS: @AM_CPPFLAGS@\n"
+@@ -72,7 +72,7 @@ const char H5build_settings[]=
+     "               Module Directory: @H5_FORTRAN_MODULE_DIR@\n"
+     "\n"
+     "                            C++: @HDF5_BUILD_CPP_LIB@\n"
+-    "                   C++ Compiler: @H5_CPP_COMPILER@\n"
++    "                   C++ Compiler: \n"
+     "                      C++ Flags: @CMAKE_CXX_FLAGS@ @HDF5_BUILD_MODE_CXX_FLAGS@\n"
+     "                   H5 C++ Flags: @HDF5_CMAKE_CXX_FLAGS@\n"
+     "                   AM C++ Flags: @AM_CXXFLAGS@\n"
 diff --git a/src/libhdf5.settings.in b/src/libhdf5.settings.in
-index e112119328..1bcc3a9c8e 100644
+index 60aabcc..5dcad7c 100644
 --- a/src/libhdf5.settings.in
 +++ b/src/libhdf5.settings.in
 @@ -6,7 +6,7 @@ General Information:
@@ -20,7 +47,34 @@ index e112119328..1bcc3a9c8e 100644
                    Configured on: @CONFIG_DATE@
                    Configured by: @CMAKE_GENERATOR@
 -                    Host system: @CMAKE_HOST_SYSTEM@
-+                    Host system:
++                    Host system: 
                Uname information: @CMAKE_SYSTEM_NAME@
                         Byte sex: @BYTESEX@
               Installation point: @CMAKE_INSTALL_PREFIX@
+@@ -27,14 +27,14 @@ Linking Options:
+                      H5_LDFLAGS: @H5_LDFLAGS@
+                      AM_LDFLAGS: @AM_LDFLAGS@
+                 Extra libraries: @LINK_LIBS_SETTINGS@
+-                       Archiver: @CMAKE_AR@
++                       Archiver: 
+                        AR_FLAGS:
+-                         Ranlib: @CMAKE_RANLIB@
++                         Ranlib: 
+ 
+ Languages:
+ ----------
+                               C: YES
+-                     C Compiler: @CMAKE_C_COMPILER@ @CMAKE_C_COMPILER_VERSION@
++                     C Compiler: 
+                        CPPFLAGS: @CPPFLAGS@
+                     H5_CPPFLAGS: @H5_CPPFLAGS@
+                     AM_CPPFLAGS: @AM_CPPFLAGS@
+@@ -54,7 +54,7 @@ Languages:
+                Module Directory: @H5_FORTRAN_MODULE_DIR@
+ 
+                             C++: @HDF5_BUILD_CPP_LIB@
+-                   C++ Compiler: @H5_CPP_COMPILER@
++                   C++ Compiler: 
+                       C++ Flags: @CMAKE_CXX_FLAGS@ @HDF5_BUILD_MODE_CXX_FLAGS@
+                    H5 C++ Flags: @HDF5_CMAKE_CXX_FLAGS@
+                    AM C++ Flags: @AM_CXXFLAGS@
