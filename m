From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vym: nixfmt-rfc-style and hammer
Date: Sun, 13 Oct 2024 14:41:56 +0000
Message-ID: <348278.patch.1236eb79b30e@nixpkgs.nixlore.dev>
In-Reply-To: <348278@nixpkgs.nixlore.dev>
References: <348278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348278/commits/1236eb79b30e5789dd71f97c6739af876ab5ffd6
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- use lib.getExe
- put patches on a dedicated directory
---
 .../misc/vym/000-fix-zip-paths.diff           | 21 --------
 pkgs/applications/misc/vym/default.nix        | 50 ++++++++++++-------
 .../misc/vym/patches/0000-fix-zip-paths.diff  | 21 ++++++++
 3 files changed, 53 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/applications/misc/vym/000-fix-zip-paths.diff
 create mode 100644 pkgs/applications/misc/vym/patches/0000-fix-zip-paths.diff

diff --git a/pkgs/applications/misc/vym/000-fix-zip-paths.diff b/pkgs/applications/misc/vym/000-fix-zip-paths.diff
deleted file mode 100644
index 37512aded12f..000000000000
--- a/pkgs/applications/misc/vym/000-fix-zip-paths.diff
+++ /dev/null
@@ -1,21 +0,0 @@
-diff -Naur source-old/src/main.cpp source-new/src/main.cpp
---- source-old/src/main.cpp	1969-12-31 21:00:01.000000000 -0300
-+++ source-new/src/main.cpp	2022-10-23 22:30:00.463905363 -0300
-@@ -286,13 +286,10 @@
-     // Platform specific settings
-     vymPlatform = QSysInfo::prettyProductName();
- 
--#if defined(Q_OS_WINDOWS)
--    // Only Windows 10 has tar. Older windows versions not supported.
--    zipToolPath = "tar";
--#else
--    zipToolPath = "/usr/bin/zip";
--    unzipToolPath = "/usr/bin/unzip";
--#endif
-+    // Nixpkgs-specific hack
-+    zipToolPath = "@zipPath@";
-+    unzipToolPath = "@unzipPath@";
-+
-     iconPath = vymBaseDir.path() + "/icons/";
-     flagsPath = vymBaseDir.path() + "/flags/";
- 
diff --git a/pkgs/applications/misc/vym/default.nix b/pkgs/applications/misc/vym/default.nix
index b685a5e1d8af..bafae7dad58e 100644
--- a/pkgs/applications/misc/vym/default.nix
+++ b/pkgs/applications/misc/vym/default.nix
@@ -1,16 +1,22 @@
-{ lib
-, stdenv
-, cmake
-, fetchFromGitHub
-, pkg-config
-, substituteAll
-, unzip
-, zip
-, qt5
+{
+  lib,
+  cmake,
+  fetchFromGitHub,
+  pkg-config,
+  qt5,
+  stdenv,
+  substituteAll,
+  unzip,
+  zip,
 }:
 
 let
-  inherit (qt5) qtbase qtscript qtsvg wrapQtAppsHook;
+  inherit (qt5)
+    qtbase
+    qtscript
+    qtsvg
+    wrapQtAppsHook
+    ;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vym";
@@ -23,13 +29,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-5cHhv9GDjJvSqGJ+7fI0xaWCiXw/0WP0Bem/ZRV8Y7M=";
   };
 
-  outputs = [ "out" "man" ];
+  outputs = [
+    "out"
+    "man"
+  ];
 
   patches = [
     (substituteAll {
-      src = ./000-fix-zip-paths.diff;
-      zipPath = "${zip}/bin/zip";
-      unzipPath = "${unzip}/bin/unzip";
+      src = ./patches/0000-fix-zip-paths.diff;
+      zipPath = "${lib.getExe zip}";
+      unzipPath = "${lib.getExe unzip}";
     })
   ];
 
@@ -45,16 +54,20 @@ stdenv.mkDerivation (finalAttrs: {
     qtsvg
   ];
 
-  strictDeps = true;
-
   qtWrapperArgs = [
-    "--prefix PATH : ${lib.makeBinPath [ unzip zip ]}"
+    "--prefix PATH : ${
+      lib.makeBinPath [
+        unzip
+        zip
+      ]
+    }"
   ];
 
+  strictDeps = true;
+
   meta = {
     homepage = "http://www.insilmaril.de/vym/";
     description = "Mind-mapping software";
-    mainProgram = "vym";
     longDescription = ''
       VYM (View Your Mind) is a tool to generate and manipulate maps which show
       your thoughts. Such maps can help you to improve your creativity and
@@ -67,6 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
       work with such maps.
     '';
     license = with lib.licenses; [ gpl2Plus ];
+    mainProgram = "vym";
     maintainers = with lib.maintainers; [ AndersonTorres ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/applications/misc/vym/patches/0000-fix-zip-paths.diff b/pkgs/applications/misc/vym/patches/0000-fix-zip-paths.diff
new file mode 100644
index 000000000000..37512aded12f
--- /dev/null
+++ b/pkgs/applications/misc/vym/patches/0000-fix-zip-paths.diff
@@ -0,0 +1,21 @@
+diff -Naur source-old/src/main.cpp source-new/src/main.cpp
+--- source-old/src/main.cpp	1969-12-31 21:00:01.000000000 -0300
++++ source-new/src/main.cpp	2022-10-23 22:30:00.463905363 -0300
+@@ -286,13 +286,10 @@
+     // Platform specific settings
+     vymPlatform = QSysInfo::prettyProductName();
+ 
+-#if defined(Q_OS_WINDOWS)
+-    // Only Windows 10 has tar. Older windows versions not supported.
+-    zipToolPath = "tar";
+-#else
+-    zipToolPath = "/usr/bin/zip";
+-    unzipToolPath = "/usr/bin/unzip";
+-#endif
++    // Nixpkgs-specific hack
++    zipToolPath = "@zipPath@";
++    unzipToolPath = "@unzipPath@";
++
+     iconPath = vymBaseDir.path() + "/icons/";
+     flagsPath = vymBaseDir.path() + "/flags/";
+ 
