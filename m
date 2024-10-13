From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vym: migrate to by-name
Date: Sun, 13 Oct 2024 14:41:57 +0000
Message-ID: <348278.patch.fbd723ff804e@nixpkgs.nixlore.dev>
In-Reply-To: <348278@nixpkgs.nixlore.dev>
References: <348278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348278/commits/fbd723ff804ed99058982559012a8ebcd637cda4
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/vym/default.nix        | 87 -------------------
 .../misc/vym/patches/0000-fix-zip-paths.diff  | 21 -----
 pkgs/by-name/vy/vym/package.nix               | 87 +++++++++++++++++++
 .../vy/vym/patches/0000-fix-zip-paths.diff    | 21 +++++
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 108 insertions(+), 110 deletions(-)
 delete mode 100644 pkgs/applications/misc/vym/default.nix
 delete mode 100644 pkgs/applications/misc/vym/patches/0000-fix-zip-paths.diff
 create mode 100644 pkgs/by-name/vy/vym/package.nix
 create mode 100644 pkgs/by-name/vy/vym/patches/0000-fix-zip-paths.diff

diff --git a/pkgs/applications/misc/vym/default.nix b/pkgs/applications/misc/vym/default.nix
deleted file mode 100644
index bafae7dad58e..000000000000
--- a/pkgs/applications/misc/vym/default.nix
+++ /dev/null
@@ -1,87 +0,0 @@
-{
-  lib,
-  cmake,
-  fetchFromGitHub,
-  pkg-config,
-  qt5,
-  stdenv,
-  substituteAll,
-  unzip,
-  zip,
-}:
-
-let
-  inherit (qt5)
-    qtbase
-    qtscript
-    qtsvg
-    wrapQtAppsHook
-    ;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "vym";
-  version = "2.9.26";
-
-  src = fetchFromGitHub {
-    owner = "insilmaril";
-    repo = "vym";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-5cHhv9GDjJvSqGJ+7fI0xaWCiXw/0WP0Bem/ZRV8Y7M=";
-  };
-
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  patches = [
-    (substituteAll {
-      src = ./patches/0000-fix-zip-paths.diff;
-      zipPath = "${lib.getExe zip}";
-      unzipPath = "${lib.getExe unzip}";
-    })
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-    qtscript
-    qtsvg
-  ];
-
-  qtWrapperArgs = [
-    "--prefix PATH : ${
-      lib.makeBinPath [
-        unzip
-        zip
-      ]
-    }"
-  ];
-
-  strictDeps = true;
-
-  meta = {
-    homepage = "http://www.insilmaril.de/vym/";
-    description = "Mind-mapping software";
-    longDescription = ''
-      VYM (View Your Mind) is a tool to generate and manipulate maps which show
-      your thoughts. Such maps can help you to improve your creativity and
-      effectivity. You can use them for time management, to organize tasks, to
-      get an overview over complex contexts, to sort your ideas etc.
-
-      Maps can be drawn by hand on paper or a flip chart and help to structure
-      your thoughs. While a tree like structure like shown on this page can be
-      drawn by hand or any drawing software vym offers much more features to
-      work with such maps.
-    '';
-    license = with lib.licenses; [ gpl2Plus ];
-    mainProgram = "vym";
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/applications/misc/vym/patches/0000-fix-zip-paths.diff b/pkgs/applications/misc/vym/patches/0000-fix-zip-paths.diff
deleted file mode 100644
index 37512aded12f..000000000000
--- a/pkgs/applications/misc/vym/patches/0000-fix-zip-paths.diff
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
diff --git a/pkgs/by-name/vy/vym/package.nix b/pkgs/by-name/vy/vym/package.nix
new file mode 100644
index 000000000000..bafae7dad58e
--- /dev/null
+++ b/pkgs/by-name/vy/vym/package.nix
@@ -0,0 +1,87 @@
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
+}:
+
+let
+  inherit (qt5)
+    qtbase
+    qtscript
+    qtsvg
+    wrapQtAppsHook
+    ;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vym";
+  version = "2.9.26";
+
+  src = fetchFromGitHub {
+    owner = "insilmaril";
+    repo = "vym";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-5cHhv9GDjJvSqGJ+7fI0xaWCiXw/0WP0Bem/ZRV8Y7M=";
+  };
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  patches = [
+    (substituteAll {
+      src = ./patches/0000-fix-zip-paths.diff;
+      zipPath = "${lib.getExe zip}";
+      unzipPath = "${lib.getExe unzip}";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qtbase
+    qtscript
+    qtsvg
+  ];
+
+  qtWrapperArgs = [
+    "--prefix PATH : ${
+      lib.makeBinPath [
+        unzip
+        zip
+      ]
+    }"
+  ];
+
+  strictDeps = true;
+
+  meta = {
+    homepage = "http://www.insilmaril.de/vym/";
+    description = "Mind-mapping software";
+    longDescription = ''
+      VYM (View Your Mind) is a tool to generate and manipulate maps which show
+      your thoughts. Such maps can help you to improve your creativity and
+      effectivity. You can use them for time management, to organize tasks, to
+      get an overview over complex contexts, to sort your ideas etc.
+
+      Maps can be drawn by hand on paper or a flip chart and help to structure
+      your thoughs. While a tree like structure like shown on this page can be
+      drawn by hand or any drawing software vym offers much more features to
+      work with such maps.
+    '';
+    license = with lib.licenses; [ gpl2Plus ];
+    mainProgram = "vym";
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/vy/vym/patches/0000-fix-zip-paths.diff b/pkgs/by-name/vy/vym/patches/0000-fix-zip-paths.diff
new file mode 100644
index 000000000000..37512aded12f
--- /dev/null
+++ b/pkgs/by-name/vy/vym/patches/0000-fix-zip-paths.diff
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3e7e728dddbd..94624ee12ea1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33402,8 +33402,6 @@ with pkgs;
 
   vwm = callPackage ../applications/window-managers/vwm { };
 
-  vym = callPackage ../applications/misc/vym { };
-
   wad = callPackage ../tools/security/wad { };
 
   wafw00f = callPackage ../tools/security/wafw00f { };
