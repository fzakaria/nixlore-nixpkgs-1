From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jasper: migrate to by-name
Date: Sun, 29 Oct 2023 02:34:55 +0000
Message-ID: <264080.patch.3777538c3f92@nixpkgs.nixlore.dev>
In-Reply-To: <264080@nixpkgs.nixlore.dev>
References: <264080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264080/commits/3777538c3f927ce29fd1126ca28fff41389dc9e0
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jasper/package.nix            | 52 +++++++++++++++++++
 pkgs/development/libraries/jasper/default.nix | 48 -----------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 52 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/ja/jasper/package.nix
 delete mode 100644 pkgs/development/libraries/jasper/default.nix

diff --git a/pkgs/by-name/ja/jasper/package.nix b/pkgs/by-name/ja/jasper/package.nix
new file mode 100644
index 000000000000..e154c2ca720f
--- /dev/null
+++ b/pkgs/by-name/ja/jasper/package.nix
@@ -0,0 +1,52 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "jasper";
+  version = "2.0.32";
+
+  src = fetchFromGitHub {
+    owner = "jasper-software";
+    repo = "jasper";
+    rev = "version-${finalAttrs.version}";
+    hash = "sha256-Uwgtex0MWC/pOmEr8itHMIa4wxd97c/tsTzcLgV8D0I=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  cmakeBuildDir = "build-directory";
+
+  strictDeps = true;
+
+  meta = {
+    homepage = "https://jasper-software.github.io/jasper/";
+    description = "Image processing/coding toolkit";
+    longDescription = ''
+      JasPer is a software toolkit for the handling of image data. The software
+      provides a means for representing images, and facilitates the manipulation
+      of image data, as well as the import/export of such data in numerous
+      formats (e.g., JPEG-2000 JP2, JPEG, PNM, BMP, Sun Rasterfile, and
+      PGX). The import functionality supports the auto-detection (i.e.,
+      automatic determination) of the image format, eliminating the need to
+      explicitly identify the format of coded input data. A simple color
+      management engine is also provided in order to allow the accurate
+      representation of color. Partial support is included for the ICC color
+      profile file format, an industry standard for specifying color.
+
+      The JasPer software consists of a library and several application
+      programs. The code is written in the C programming language. This language
+      was chosen primarily due to the availability of C development environments
+      for most computing platforms when JasPer was first developed, circa 1999.
+    '';
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/development/libraries/jasper/default.nix b/pkgs/development/libraries/jasper/default.nix
deleted file mode 100644
index 2df3e554c9b6..000000000000
--- a/pkgs/development/libraries/jasper/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, pkg-config
-}:
-
-stdenv.mkDerivation rec {
-  pname = "jasper";
-  version = "2.0.32";
-
-  src = fetchFromGitHub {
-    owner = "jasper-software";
-    repo = pname;
-    rev = "version-${version}";
-    hash = "sha256-Uwgtex0MWC/pOmEr8itHMIa4wxd97c/tsTzcLgV8D0I=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  meta = with lib; {
-    homepage = "https://jasper-software.github.io/jasper/";
-    description = "Image processing/coding toolkit";
-    longDescription = ''
-      JasPer is a software toolkit for the handling of image data. The software
-      provides a means for representing images, and facilitates the manipulation
-      of image data, as well as the import/export of such data in numerous
-      formats (e.g., JPEG-2000 JP2, JPEG, PNM, BMP, Sun Rasterfile, and
-      PGX). The import functionality supports the auto-detection (i.e.,
-      automatic determination) of the image format, eliminating the need to
-      explicitly identify the format of coded input data. A simple color
-      management engine is also provided in order to allow the accurate
-      representation of color. Partial support is included for the ICC color
-      profile file format, an industry standard for specifying color.
-
-      The JasPer software consists of a library and several application
-      programs. The code is written in the C programming language. This language
-      was chosen primarily due to the availability of C development environments
-      for most computing platforms when JasPer was first developed, circa 1999.
-    '';
-    license = licenses.free; # MIT-like
-    maintainers = with maintainers; [ AndersonTorres ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 92da00a96077..ae6fec7d531a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22252,8 +22252,6 @@ with pkgs;
 
   jarowinkler-cpp = callPackage ../development/libraries/jarowinkler-cpp { };
 
-  jasper = callPackage ../development/libraries/jasper { };
-
   jbig2dec = callPackage ../development/libraries/jbig2dec { };
 
   jbig2enc = callPackage ../development/libraries/jbig2enc { };
