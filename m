From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yuview: move to by-name
Date: Thu, 05 Jun 2025 01:57:03 +0000
Message-ID: <414111.patch.feda583a3432@nixpkgs.nixlore.dev>
In-Reply-To: <414111@nixpkgs.nixlore.dev>
References: <414111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414111/commits/feda583a343268046e3bb94b407249427f93e0e4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/yuview/default.nix    | 51 -------------------
 .../video/yuview/disable_version_check.patch  | 15 ------
 .../yu/yuview/disable_version_check.patch     | 15 ++++++
 pkgs/by-name/yu/yuview/package.nix            | 50 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/qt5-packages.nix               |  2 -
 6 files changed, 65 insertions(+), 70 deletions(-)
 delete mode 100644 pkgs/applications/video/yuview/default.nix
 delete mode 100644 pkgs/applications/video/yuview/disable_version_check.patch
 create mode 100644 pkgs/by-name/yu/yuview/disable_version_check.patch
 create mode 100644 pkgs/by-name/yu/yuview/package.nix

diff --git a/pkgs/applications/video/yuview/default.nix b/pkgs/applications/video/yuview/default.nix
deleted file mode 100644
index 1148dfa252d4..000000000000
--- a/pkgs/applications/video/yuview/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  qmake,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "yuview";
-  version = "2.14";
-
-  src = fetchFromGitHub {
-    owner = "IENT";
-    repo = "YUView";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-YuKPRYBr1CKrwickk1T89ZCYFt99jP86tdanp+JZMO4=";
-  };
-
-  nativeBuildInputs = [
-    qmake
-    wrapQtAppsHook
-  ];
-
-  patches = [ ./disable_version_check.patch ];
-
-  enableParallelBuilding = true;
-
-  meta = {
-    changelog = "https://github.com/IENT/YUView/releases/tag/${finalAttrs.src.tag}";
-    homepage = "https://ient.github.io/YUView";
-    description = "YUV Viewer and Analysis Tool";
-    longDescription = ''
-      YUView is a Qt based YUV player with an advanced analytic toolset for
-      Linux, Windows and Mac. At its core, YUView is a powerful YUV player that
-      can open and show almost any YUV format. With its simple interface it is
-      easy to navigate through sequences and inspect details and a side by side
-      and comparison view can help to spot differences between two sequences. A
-      sophisticated statistics renderer can overlay the video with supplemental
-      information. More features include playlists, support for visual tests and
-      presentations, support of compressed formats (through libde265 and
-      FFmpeg), support for raw RGB files as well as image files and image
-      sequences, and many more. Further information can be found in the YUV help
-      in the application itself or in our wiki.
-    '';
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ leixb ];
-    platforms = lib.platforms.unix;
-    mainProgram = "YUView";
-  };
-})
diff --git a/pkgs/applications/video/yuview/disable_version_check.patch b/pkgs/applications/video/yuview/disable_version_check.patch
deleted file mode 100644
index c13cb9e9b5bd..000000000000
--- a/pkgs/applications/video/yuview/disable_version_check.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/YUViewLib/src/common/Typedef.h b/YUViewLib/src/common/Typedef.h
---- a/YUViewLib/src/common/Typedef.h
-+++ b/YUViewLib/src/common/Typedef.h
-@@ -212,12 +212,7 @@ private:
- #define YUVIEW_VERSION "Unknown"
- #endif
- 
--#ifndef YUVIEW_HASH
- #define VERSION_CHECK 0
--#define YUVIEW_HASH 0
--#else
--#define VERSION_CHECK 1
--#endif
- 
- #define MAX_RECENT_FILES 10
diff --git a/pkgs/by-name/yu/yuview/disable_version_check.patch b/pkgs/by-name/yu/yuview/disable_version_check.patch
new file mode 100644
index 000000000000..c13cb9e9b5bd
--- /dev/null
+++ b/pkgs/by-name/yu/yuview/disable_version_check.patch
@@ -0,0 +1,15 @@
+diff --git a/YUViewLib/src/common/Typedef.h b/YUViewLib/src/common/Typedef.h
+--- a/YUViewLib/src/common/Typedef.h
++++ b/YUViewLib/src/common/Typedef.h
+@@ -212,12 +212,7 @@ private:
+ #define YUVIEW_VERSION "Unknown"
+ #endif
+ 
+-#ifndef YUVIEW_HASH
+ #define VERSION_CHECK 0
+-#define YUVIEW_HASH 0
+-#else
+-#define VERSION_CHECK 1
+-#endif
+ 
+ #define MAX_RECENT_FILES 10
diff --git a/pkgs/by-name/yu/yuview/package.nix b/pkgs/by-name/yu/yuview/package.nix
new file mode 100644
index 000000000000..6993ec3aa74d
--- /dev/null
+++ b/pkgs/by-name/yu/yuview/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "yuview";
+  version = "2.14";
+
+  src = fetchFromGitHub {
+    owner = "IENT";
+    repo = "YUView";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YuKPRYBr1CKrwickk1T89ZCYFt99jP86tdanp+JZMO4=";
+  };
+
+  nativeBuildInputs = [
+    libsForQt5.qmake
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  patches = [ ./disable_version_check.patch ];
+
+  enableParallelBuilding = true;
+
+  meta = {
+    changelog = "https://github.com/IENT/YUView/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://ient.github.io/YUView";
+    description = "YUV Viewer and Analysis Tool";
+    longDescription = ''
+      YUView is a Qt based YUV player with an advanced analytic toolset for
+      Linux, Windows and Mac. At its core, YUView is a powerful YUV player that
+      can open and show almost any YUV format. With its simple interface it is
+      easy to navigate through sequences and inspect details and a side by side
+      and comparison view can help to spot differences between two sequences. A
+      sophisticated statistics renderer can overlay the video with supplemental
+      information. More features include playlists, support for visual tests and
+      presentations, support of compressed formats (through libde265 and
+      FFmpeg), support for raw RGB files as well as image files and image
+      sequences, and many more. Further information can be found in the YUV help
+      in the application itself or in our wiki.
+    '';
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ leixb ];
+    platforms = lib.platforms.unix;
+    mainProgram = "YUView";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 91e9769d22e0..144b003a1bff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14640,8 +14640,6 @@ with pkgs;
 
   youtube-viewer = perlPackages.WWWYoutubeViewer;
 
-  yuview = libsForQt5.yuview;
-
   zathuraPkgs = callPackage ../applications/misc/zathura { };
   zathura = zathuraPkgs.zathuraWrapper;
 
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index 0ca29f61a4e4..9d67d8024bcc 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -326,8 +326,6 @@ makeScopeWithSplicing' {
         xp-pen-g430-driver = callPackage ../os-specific/linux/xp-pen-drivers/g430 { };
 
         xwaylandvideobridge = callPackage ../tools/wayland/xwaylandvideobridge { };
-
-        yuview = callPackage ../applications/video/yuview { };
       }
     ))
   );
