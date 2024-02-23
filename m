From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastcdr: 2.1.3 -> 2.2.0
Date: Fri, 23 Feb 2024 10:17:32 +0000
Message-ID: <290836.patch.bf9230c4bc50@nixpkgs.nixlore.dev>
In-Reply-To: <290836@nixpkgs.nixlore.dev>
References: <290836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290836/commits/bf9230c4bc5075392951b3e223c588e995259824
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/eProsima/Fast-CDR/releases/tag/v2.2.0
---
 .../0001-Do-not-require-wget-and-unzip.patch  | 34 ++++++++++
 pkgs/by-name/fa/fastcdr/package.nix           | 56 ++++++++++++++++
 .../0001-Do-not-require-wget-and-unzip.patch  | 34 ----------
 .../development/libraries/fastcdr/default.nix | 64 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 90 insertions(+), 100 deletions(-)
 create mode 100644 pkgs/by-name/fa/fastcdr/0001-Do-not-require-wget-and-unzip.patch
 create mode 100644 pkgs/by-name/fa/fastcdr/package.nix
 delete mode 100644 pkgs/development/libraries/fastcdr/0001-Do-not-require-wget-and-unzip.patch
 delete mode 100644 pkgs/development/libraries/fastcdr/default.nix

diff --git a/pkgs/by-name/fa/fastcdr/0001-Do-not-require-wget-and-unzip.patch b/pkgs/by-name/fa/fastcdr/0001-Do-not-require-wget-and-unzip.patch
new file mode 100644
index 000000000000..8908beb08240
--- /dev/null
+++ b/pkgs/by-name/fa/fastcdr/0001-Do-not-require-wget-and-unzip.patch
@@ -0,0 +1,34 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+Date: Sat, 5 Jun 2021 14:50:26 +0200
+Subject: [PATCH] Do not require wget and unzip
+
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 2261fe7..ce8edad 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -243,21 +243,6 @@ if(BUILD_DOCUMENTATION)
+         set(DOXYFILE_MAKE make.bat)
+     endif()
+ 
+-    if(NOT CHECK_DOCUMENTATION)
+-        find_program(WGET_EXE wget)
+-        if(WGET_EXE)
+-            message(STATUS "Found WGet: ${WGET_EXE}")
+-        else()
+-            message(FATAL_ERROR "wget is needed to build the documentation. Please install it correctly")
+-        endif()
+-        find_program(UNZIP_EXE unzip)
+-        if(UNZIP_EXE)
+-            message(STATUS "Found Unzip: ${UNZIP_EXE}")
+-        else()
+-            message(FATAL_ERROR "unzip is needed to build the documentation. Please install it correctly")
+-        endif()
+-    endif()
+-
+     # Target to create documentation directories
+     add_custom_target(docdirs
+         COMMAND ${CMAKE_COMMAND} -E make_directory ${PROJECT_BINARY_DIR}/doc
+-- 
+2.40.1
+
diff --git a/pkgs/by-name/fa/fastcdr/package.nix b/pkgs/by-name/fa/fastcdr/package.nix
new file mode 100644
index 000000000000..ef9042b0982e
--- /dev/null
+++ b/pkgs/by-name/fa/fastcdr/package.nix
@@ -0,0 +1,56 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+, gtest
+, withDocs ? true
+, doxygen
+, graphviz-nox
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fastcdr";
+  version = "2.2.0";
+
+  src = fetchFromGitHub {
+    owner = "eProsima";
+    repo = "Fast-CDR";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-hhYNgBLJCTZV/fgHEH7rxlTy+qpShAykxHLbPtPA/Uw=";
+  };
+
+  patches = [
+    ./0001-Do-not-require-wget-and-unzip.patch
+  ];
+
+  cmakeFlags = lib.optional (stdenv.hostPlatform.isStatic) "-DBUILD_SHARED_LIBS=OFF"
+  # upstream turns BUILD_TESTING=OFF by default and doesn't honor cmake's default (=ON)
+  ++ lib.optional (finalAttrs.finalPackage.doCheck) "-DBUILD_TESTING=ON"
+  ++ lib.optional withDocs "-DBUILD_DOCUMENTATION=ON";
+
+  outputs = [ "out" ] ++ lib.optional withDocs "doc";
+
+  nativeBuildInputs = [
+    cmake
+  ] ++ lib.optionals withDocs [
+    doxygen
+    graphviz-nox
+  ];
+
+  doCheck = true;
+
+  checkInputs = [ gtest ];
+
+  meta = with lib; {
+    homepage = "https://github.com/eProsima/Fast-CDR";
+    description = "Serialization library for OMG's Common Data Representation (CDR)";
+    longDescription = ''
+      A C++ library that provides two serialization mechanisms. One is the
+      standard CDR serialization mechanism, while the other is a faster
+      implementation that modifies the standard.
+    '';
+    license = licenses.asl20;
+    maintainers = with maintainers; [ panicgh ];
+    platforms = platforms.unix;
+  };
+})
diff --git a/pkgs/development/libraries/fastcdr/0001-Do-not-require-wget-and-unzip.patch b/pkgs/development/libraries/fastcdr/0001-Do-not-require-wget-and-unzip.patch
deleted file mode 100644
index 8908beb08240..000000000000
--- a/pkgs/development/libraries/fastcdr/0001-Do-not-require-wget-and-unzip.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-Date: Sat, 5 Jun 2021 14:50:26 +0200
-Subject: [PATCH] Do not require wget and unzip
-
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 2261fe7..ce8edad 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -243,21 +243,6 @@ if(BUILD_DOCUMENTATION)
-         set(DOXYFILE_MAKE make.bat)
-     endif()
- 
--    if(NOT CHECK_DOCUMENTATION)
--        find_program(WGET_EXE wget)
--        if(WGET_EXE)
--            message(STATUS "Found WGet: ${WGET_EXE}")
--        else()
--            message(FATAL_ERROR "wget is needed to build the documentation. Please install it correctly")
--        endif()
--        find_program(UNZIP_EXE unzip)
--        if(UNZIP_EXE)
--            message(STATUS "Found Unzip: ${UNZIP_EXE}")
--        else()
--            message(FATAL_ERROR "unzip is needed to build the documentation. Please install it correctly")
--        endif()
--    endif()
--
-     # Target to create documentation directories
-     add_custom_target(docdirs
-         COMMAND ${CMAKE_COMMAND} -E make_directory ${PROJECT_BINARY_DIR}/doc
--- 
-2.40.1
-
diff --git a/pkgs/development/libraries/fastcdr/default.nix b/pkgs/development/libraries/fastcdr/default.nix
deleted file mode 100644
index a5f87ec7b312..000000000000
--- a/pkgs/development/libraries/fastcdr/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, cmake
-, gtest
-, withDocs ? true
-, doxygen
-, graphviz-nox
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "fastcdr";
-  version = "2.1.3";
-
-  src = fetchFromGitHub {
-    owner = "eProsima";
-    repo = "Fast-CDR";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-eSf6LNTVsGEBXjTmTBjjWKBqs68pbnVcw1p2bi1Asgg=";
-  };
-
-  patches = [
-    ./0001-Do-not-require-wget-and-unzip.patch
-  ];
-
-  # Fix doc generation error with doxygen >= 1.10.0
-  # see https://github.com/eProsima/Fast-CDR/issues/193
-  postPatch = ''
-    substituteInPlace ./doxyfile.in --replace \
-      "WARN_AS_ERROR          = YES" \
-      "WARN_AS_ERROR          = NO"
-  '';
-
-  cmakeFlags = lib.optional (stdenv.hostPlatform.isStatic) "-DBUILD_SHARED_LIBS=OFF"
-  # upstream turns BUILD_TESTING=OFF by default and doesn't honor cmake's default (=ON)
-  ++ lib.optional (finalAttrs.finalPackage.doCheck) "-DBUILD_TESTING=ON"
-  ++ lib.optional withDocs "-DBUILD_DOCUMENTATION=ON";
-
-  outputs = [ "out" ] ++ lib.optional withDocs "doc";
-
-  nativeBuildInputs = [
-    cmake
-  ] ++ lib.optionals withDocs [
-    doxygen
-    graphviz-nox
-  ];
-
-  doCheck = true;
-
-  checkInputs = [ gtest ];
-
-  meta = with lib; {
-    homepage = "https://github.com/eProsima/Fast-CDR";
-    description = "Serialization library for OMG's Common Data Representation (CDR)";
-    longDescription = ''
-      A C++ library that provides two serialization mechanisms. One is the
-      standard CDR serialization mechanism, while the other is a faster
-      implementation that modifies the standard.
-    '';
-    license = licenses.asl20;
-    maintainers = with maintainers; [ panicgh ];
-    platforms = platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 561247510148..acae2e3c9f64 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21055,8 +21055,6 @@ with pkgs;
     autoreconfHook = buildPackages.autoreconfHook269;
   };
 
-  fastcdr = callPackage ../development/libraries/fastcdr { };
-
   fbthrift = callPackage ../development/libraries/fbthrift { };
 
   fb303 = callPackage ../development/libraries/fb303 { };
