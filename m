From: "Matteo Pacini" <m@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] easyaudiosync: 1.1.1 -> 1.1.2
Date: Fri, 01 Nov 2024 16:58:02 +0000
Message-ID: <352924.patch.c055b007ece0@nixpkgs.nixlore.dev>
In-Reply-To: <352924@nixpkgs.nixlore.dev>
References: <352924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352924/commits/c055b007ece0431b45f9f79d75c2c861f8ee86f5
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../easyaudiosync/0001-fix-project-name.patch |  4 ++--
 .../0002-fix-qt67-deprecated-methods.patch    | 21 -------------------
 .../audio/easyaudiosync/default.nix           |  5 ++---
 3 files changed, 4 insertions(+), 26 deletions(-)
 delete mode 100644 pkgs/applications/audio/easyaudiosync/0002-fix-qt67-deprecated-methods.patch

diff --git a/pkgs/applications/audio/easyaudiosync/0001-fix-project-name.patch b/pkgs/applications/audio/easyaudiosync/0001-fix-project-name.patch
index ed7a462d02c6..ebd13112e796 100644
--- a/pkgs/applications/audio/easyaudiosync/0001-fix-project-name.patch
+++ b/pkgs/applications/audio/easyaudiosync/0001-fix-project-name.patch
@@ -1,5 +1,5 @@
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 7065538..b2716e1 100644
+index 34f3094..b161ba8 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
 @@ -4,7 +4,7 @@ if (VCPKG)
@@ -8,6 +8,6 @@ index 7065538..b2716e1 100644
  
 -project("Easy Audio Sync"
 +project("easyaudiosync"
-   VERSION 1.1.1
+   VERSION 1.1.2
    DESCRIPTION "Audio library syncing and conversion utility"
    HOMEPAGE_URL "https://github.com/complexlogic/EasyAudioSync"
diff --git a/pkgs/applications/audio/easyaudiosync/0002-fix-qt67-deprecated-methods.patch b/pkgs/applications/audio/easyaudiosync/0002-fix-qt67-deprecated-methods.patch
deleted file mode 100644
index 523c1821a10f..000000000000
--- a/pkgs/applications/audio/easyaudiosync/0002-fix-qt67-deprecated-methods.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
-index e7befae..8689f13 100644
---- a/src/CMakeLists.txt
-+++ b/src/CMakeLists.txt
-@@ -43,11 +43,14 @@ configure_file("${PROJECT_SOURCE_DIR}/translations/languages.hpp.in" "${PROJECT_
- 
- # Make lupdate target for Qt 6
- if (${QT_VERSION} VERSION_GREATER_EQUAL "6")
--  qt_add_lupdate(${EXECUTABLE_NAME}
-+  qt_add_lupdate(
-     TS_FILES ${TS_FILES} "${PROJECT_SOURCE_DIR}/translations/source.ts"
-+    SOURCE_TARGETS ${EXECUTABLE_NAME}
-   )
- endif ()
--qt_add_translation(QM_FILES "${TS_FILES}")
-+qt_add_translations(
-+  ${EXECUTABLE_NAME} 
-+)
- foreach (FILE ${QM_FILES})
-   get_filename_component(BASENAME ${FILE} NAME)
-   string(APPEND TRANSLATION_FILES "    <file>${BASENAME}</file>\n")
diff --git a/pkgs/applications/audio/easyaudiosync/default.nix b/pkgs/applications/audio/easyaudiosync/default.nix
index 38fe6b15d937..b5f6a522ff5a 100644
--- a/pkgs/applications/audio/easyaudiosync/default.nix
+++ b/pkgs/applications/audio/easyaudiosync/default.nix
@@ -15,18 +15,17 @@
 
 stdenv.mkDerivation rec {
   pname = "easyaudiosync";
-  version = "1.1.1";
+  version = "1.1.2";
 
   src = fetchFromGitHub {
     owner = "complexlogic";
     repo = "EasyAudioSync";
     rev = "v${version}";
-    hash = "sha256-w98tj9BuixPhuDgwn74EYY0gvKH6kbfQmtg030RWRU0=";
+    hash = "sha256-UCOL4DzynKjNDvS0HZ4/K+Wn5lOqHZ0bNop0zqJl5kc=";
   };
 
   patches = [
     ./0001-fix-project-name.patch
-    ./0002-fix-qt67-deprecated-methods.patch
     ./0003-fix-darwin-app.patch
     ./0004-force-qt6.patch
   ];
