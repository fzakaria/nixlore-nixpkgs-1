From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antimony: move to by-name
Date: Fri, 27 Jun 2025 01:34:01 +0000
Message-ID: <420397.patch.7f44f8f1c52d@nixpkgs.nixlore.dev>
In-Reply-To: <420397@nixpkgs.nixlore.dev>
References: <420397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420397/commits/7f44f8f1c52dbf8808539bc75abc8c49ab09eb28
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/antimony/default.nix             | 101 ------------------
 .../graphics/antimony/mimetype.xml            |   7 --
 .../graphics/antimony/paths-fix.patch         |  21 ----
 pkgs/by-name/an/antimony/mimetype.xml         |   7 ++
 pkgs/by-name/an/antimony/package.nix          | 100 +++++++++++++++++
 pkgs/by-name/an/antimony/paths-fix.patch      |  21 ++++
 pkgs/top-level/all-packages.nix               |   2 -
 7 files changed, 128 insertions(+), 131 deletions(-)
 delete mode 100644 pkgs/applications/graphics/antimony/default.nix
 delete mode 100644 pkgs/applications/graphics/antimony/mimetype.xml
 delete mode 100644 pkgs/applications/graphics/antimony/paths-fix.patch
 create mode 100644 pkgs/by-name/an/antimony/mimetype.xml
 create mode 100644 pkgs/by-name/an/antimony/package.nix
 create mode 100644 pkgs/by-name/an/antimony/paths-fix.patch

diff --git a/pkgs/applications/graphics/antimony/default.nix b/pkgs/applications/graphics/antimony/default.nix
deleted file mode 100644
index 4078f09d24ee..000000000000
--- a/pkgs/applications/graphics/antimony/default.nix
+++ /dev/null
@@ -1,101 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  libpng,
-  python3,
-  libGLU,
-  libGL,
-  qtbase,
-  wrapQtAppsHook,
-  ncurses,
-  cmake,
-  flex,
-  lemon,
-  makeDesktopItem,
-  copyDesktopItems,
-}:
-
-let
-  gitRev = "8b805c674adad536f9dd552b4be75fadcb3c7db6";
-  gitBranch = "develop";
-  gitTag = "0.9.3";
-in
-stdenv.mkDerivation {
-  pname = "antimony";
-  version = "2022-11-23";
-
-  src = fetchFromGitHub {
-    owner = "mkeeter";
-    repo = "antimony";
-    rev = gitRev;
-    sha256 = "NmOuBewfHqtAim2cNP62LXgRjVWuVUGweV46sY1qjGk=";
-  };
-
-  patches = [ ./paths-fix.patch ];
-
-  postPatch = ''
-    sed -i "s,/usr/local,$out,g" \
-    app/CMakeLists.txt app/app/app.cpp app/app/main.cpp
-    sed -i "s,python3,${python3.executable}," CMakeLists.txt
-  '';
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
-    install -Dm644 $src/deploy/icon.svg $out/share/icons/hicolor/scalable/apps/antimony.svg
-    install -Dm644 ${./mimetype.xml} $out/share/mime/packages/antimony.xml
-  '';
-
-  buildInputs = [
-    libpng
-    python3
-    python3.pkgs.boost
-    libGLU
-    libGL
-    qtbase
-    ncurses
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    flex
-    lemon
-    wrapQtAppsHook
-    copyDesktopItems
-  ];
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "antimony";
-      desktopName = "Antimony";
-      comment = "Tree-based Modeler";
-      genericName = "CAD Application";
-      exec = "antimony %f";
-      icon = "antimony";
-      categories = [
-        "Graphics"
-        "Science"
-        "Engineering"
-      ];
-      mimeTypes = [
-        "application/x-extension-sb"
-        "application/x-antimony"
-      ];
-      startupWMClass = "antimony";
-    })
-  ];
-
-  cmakeFlags = [
-    "-DGITREV=${gitRev}"
-    "-DGITTAG=${gitTag}"
-    "-DGITBRANCH=${gitBranch}"
-  ];
-
-  meta = with lib; {
-    description = "Computer-aided design (CAD) tool from a parallel universe";
-    mainProgram = "antimony";
-    homepage = "https://github.com/mkeeter/antimony";
-    license = licenses.mit;
-    maintainers = with maintainers; [ rnhmjoj ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/applications/graphics/antimony/mimetype.xml b/pkgs/applications/graphics/antimony/mimetype.xml
deleted file mode 100644
index c6960fba9abc..000000000000
--- a/pkgs/applications/graphics/antimony/mimetype.xml
+++ /dev/null
@@ -1,7 +0,0 @@
-<?xml version="1.0" encoding="UTF-8"?>
-<mime-info xmlns="http://www.freedesktop.org/standards/shared-mime-info">
-  <mime-type type="application/x-antimony">
-    <comment xml:lang="en">Antimony model</comment>
-    <glob pattern="*.sb"/>
-  </mime-type>
-</mime-info>
diff --git a/pkgs/applications/graphics/antimony/paths-fix.patch b/pkgs/applications/graphics/antimony/paths-fix.patch
deleted file mode 100644
index 9235dd6cdce1..000000000000
--- a/pkgs/applications/graphics/antimony/paths-fix.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/app/CMakeLists.txt b/app/CMakeLists.txt
-index ddc5c9b..d80728a 100644
---- a/app/CMakeLists.txt
-+++ b/app/CMakeLists.txt
-@@ -158,16 +158,6 @@ target_link_libraries(${ANTIMONY_APP}
- 
- ################################################################################
- 
--execute_process(COMMAND git log --pretty=format:'%h' -n 1
--                OUTPUT_VARIABLE GITREV)
--execute_process(COMMAND bash -c "git diff --quiet --exit-code || echo +"
--                OUTPUT_VARIABLE GITDIFF)
--execute_process(COMMAND git describe --exact-match --tags
--                OUTPUT_VARIABLE GITTAG
--                ERROR_QUIET)
--execute_process(COMMAND git rev-parse --abbrev-ref HEAD
--                OUTPUT_VARIABLE GITBRANCH)
--
- add_definitions(-D'GITREV="${GITREV}${GITDIFF}"'
-                 -D'GITTAG="${GITTAG}"'
-                 -D'GITBRANCH="${GITBRANCH}"')
diff --git a/pkgs/by-name/an/antimony/mimetype.xml b/pkgs/by-name/an/antimony/mimetype.xml
new file mode 100644
index 000000000000..c6960fba9abc
--- /dev/null
+++ b/pkgs/by-name/an/antimony/mimetype.xml
@@ -0,0 +1,7 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<mime-info xmlns="http://www.freedesktop.org/standards/shared-mime-info">
+  <mime-type type="application/x-antimony">
+    <comment xml:lang="en">Antimony model</comment>
+    <glob pattern="*.sb"/>
+  </mime-type>
+</mime-info>
diff --git a/pkgs/by-name/an/antimony/package.nix b/pkgs/by-name/an/antimony/package.nix
new file mode 100644
index 000000000000..05c29ae9e698
--- /dev/null
+++ b/pkgs/by-name/an/antimony/package.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libpng,
+  python3,
+  libGLU,
+  libGL,
+  libsForQt5,
+  ncurses,
+  cmake,
+  flex,
+  lemon,
+  makeDesktopItem,
+  copyDesktopItems,
+}:
+
+let
+  gitRev = "8b805c674adad536f9dd552b4be75fadcb3c7db6";
+  gitBranch = "develop";
+  gitTag = "0.9.3";
+in
+stdenv.mkDerivation {
+  pname = "antimony";
+  version = "2022-11-23";
+
+  src = fetchFromGitHub {
+    owner = "mkeeter";
+    repo = "antimony";
+    rev = gitRev;
+    sha256 = "NmOuBewfHqtAim2cNP62LXgRjVWuVUGweV46sY1qjGk=";
+  };
+
+  patches = [ ./paths-fix.patch ];
+
+  postPatch = ''
+    sed -i "s,/usr/local,$out,g" \
+    app/CMakeLists.txt app/app/app.cpp app/app/main.cpp
+    sed -i "s,python3,${python3.executable}," CMakeLists.txt
+  '';
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -Dm644 $src/deploy/icon.svg $out/share/icons/hicolor/scalable/apps/antimony.svg
+    install -Dm644 ${./mimetype.xml} $out/share/mime/packages/antimony.xml
+  '';
+
+  buildInputs = [
+    libpng
+    python3
+    python3.pkgs.boost
+    libGLU
+    libGL
+    libsForQt5.qtbase
+    ncurses
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    flex
+    lemon
+    libsForQt5.wrapQtAppsHook
+    copyDesktopItems
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "antimony";
+      desktopName = "Antimony";
+      comment = "Tree-based Modeler";
+      genericName = "CAD Application";
+      exec = "antimony %f";
+      icon = "antimony";
+      categories = [
+        "Graphics"
+        "Science"
+        "Engineering"
+      ];
+      mimeTypes = [
+        "application/x-extension-sb"
+        "application/x-antimony"
+      ];
+      startupWMClass = "antimony";
+    })
+  ];
+
+  cmakeFlags = [
+    "-DGITREV=${gitRev}"
+    "-DGITTAG=${gitTag}"
+    "-DGITBRANCH=${gitBranch}"
+  ];
+
+  meta = {
+    description = "Computer-aided design (CAD) tool from a parallel universe";
+    mainProgram = "antimony";
+    homepage = "https://github.com/mkeeter/antimony";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ rnhmjoj ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/an/antimony/paths-fix.patch b/pkgs/by-name/an/antimony/paths-fix.patch
new file mode 100644
index 000000000000..9235dd6cdce1
--- /dev/null
+++ b/pkgs/by-name/an/antimony/paths-fix.patch
@@ -0,0 +1,21 @@
+diff --git a/app/CMakeLists.txt b/app/CMakeLists.txt
+index ddc5c9b..d80728a 100644
+--- a/app/CMakeLists.txt
++++ b/app/CMakeLists.txt
+@@ -158,16 +158,6 @@ target_link_libraries(${ANTIMONY_APP}
+ 
+ ################################################################################
+ 
+-execute_process(COMMAND git log --pretty=format:'%h' -n 1
+-                OUTPUT_VARIABLE GITREV)
+-execute_process(COMMAND bash -c "git diff --quiet --exit-code || echo +"
+-                OUTPUT_VARIABLE GITDIFF)
+-execute_process(COMMAND git describe --exact-match --tags
+-                OUTPUT_VARIABLE GITTAG
+-                ERROR_QUIET)
+-execute_process(COMMAND git rev-parse --abbrev-ref HEAD
+-                OUTPUT_VARIABLE GITBRANCH)
+-
+ add_definitions(-D'GITREV="${GITREV}${GITDIFF}"'
+                 -D'GITTAG="${GITTAG}"'
+                 -D'GITBRANCH="${GITBRANCH}"')
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 09a5540fec3f..c9634dcb0544 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11830,8 +11830,6 @@ with pkgs;
   );
   android-studio-for-platform = androidStudioForPlatformPackages.stable;
 
-  antimony = libsForQt5.callPackage ../applications/graphics/antimony { };
-
   apngasm = callPackage ../applications/graphics/apngasm { };
   apngasm_2 = callPackage ../applications/graphics/apngasm/2.nix { };
 
