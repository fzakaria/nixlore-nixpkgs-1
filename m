From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] solarus-quest-editor: move to by-name
Date: Tue, 27 May 2025 16:22:43 +0000
Message-ID: <411457.patch.c73bd2a75c66@nixpkgs.nixlore.dev>
In-Reply-To: <411457@nixpkgs.nixlore.dev>
References: <411457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411457/commits/c73bd2a75c664e39868200d5a999cbc6b9de213f
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 .../so/solarus-quest-editor/package.nix       | 86 +++++++++++++++++++
 .../solarus-quest-editor/qlementine-src.patch | 13 +++
 .../tools/solarus-quest-editor/default.nix    | 86 -------------------
 .../solarus-quest-editor/qlementine-src.patch | 13 ---
 pkgs/top-level/all-packages.nix               |  3 -
 5 files changed, 99 insertions(+), 102 deletions(-)
 create mode 100644 pkgs/by-name/so/solarus-quest-editor/package.nix
 create mode 100644 pkgs/by-name/so/solarus-quest-editor/qlementine-src.patch
 delete mode 100644 pkgs/development/tools/solarus-quest-editor/default.nix
 delete mode 100644 pkgs/development/tools/solarus-quest-editor/qlementine-src.patch

diff --git a/pkgs/by-name/so/solarus-quest-editor/package.nix b/pkgs/by-name/so/solarus-quest-editor/package.nix
new file mode 100644
index 000000000000..315aedd47954
--- /dev/null
+++ b/pkgs/by-name/so/solarus-quest-editor/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  fetchFromGitHub,
+  replaceVars,
+  cmake,
+  ninja,
+  luajit,
+  SDL2,
+  SDL2_image,
+  SDL2_ttf,
+  physfs,
+  openal,
+  libmodplug,
+  libvorbis,
+  solarus,
+  glm,
+  qt6Packages,
+}:
+
+let
+  qlementine-src = fetchFromGitHub {
+    owner = "oclero";
+    repo = "qlementine";
+    tag = "v1.2.0";
+    hash = "sha256-25PKOpQl3IkBXX14gt8KKYXXJKeutQ75O7BftEqCAxk=";
+  };
+
+  inherit (qt6Packages)
+    qtbase
+    qttools
+    wrapQtAppsHook
+    ;
+in
+stdenv.mkDerivation rec {
+  pname = "solarus-quest-editor";
+  version = "2.0.0";
+
+  src = fetchFromGitLab {
+    owner = "solarus-games";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-GTslxValldReWGb3x67zRPrvQUuCO/HQSXOEQlJfAmw=";
+  };
+
+  patches = [
+    (replaceVars ./qlementine-src.patch { inherit qlementine-src; })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    qttools
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    luajit
+    SDL2
+    SDL2_image
+    SDL2_ttf
+    physfs
+    openal
+    libmodplug
+    libvorbis
+    solarus
+    qtbase
+    glm
+  ];
+
+  meta = with lib; {
+    description = "Editor for the Zelda-like ARPG game engine, Solarus";
+    mainProgram = "solarus-editor";
+    longDescription = ''
+      Solarus is a game engine for Zelda-like ARPG games written in lua.
+      Many full-fledged games have been writen for the engine.
+      Games can be created easily using the editor.
+    '';
+    homepage = "https://www.solarus-games.org";
+    license = licenses.gpl3;
+    maintainers = [ ];
+    platforms = platforms.linux;
+  };
+
+}
diff --git a/pkgs/by-name/so/solarus-quest-editor/qlementine-src.patch b/pkgs/by-name/so/solarus-quest-editor/qlementine-src.patch
new file mode 100644
index 000000000000..a19cc2538f9d
--- /dev/null
+++ b/pkgs/by-name/so/solarus-quest-editor/qlementine-src.patch
@@ -0,0 +1,13 @@
+diff --git a/cmake/AddDependencies.cmake b/cmake/AddDependencies.cmake
+index 8272d14..054c079 100644
+--- a/cmake/AddDependencies.cmake
++++ b/cmake/AddDependencies.cmake
+@@ -51,7 +51,6 @@ endif()
+ include(FetchContent)
+ FetchContent_Declare(
+   qlementine
+-  GIT_REPOSITORY https://github.com/oclero/qlementine.git
+-  GIT_TAG        v1.2.0
++  SOURCE_DIR "@qlementine-src@"
+ )
+ FetchContent_MakeAvailable(qlementine)
diff --git a/pkgs/development/tools/solarus-quest-editor/default.nix b/pkgs/development/tools/solarus-quest-editor/default.nix
deleted file mode 100644
index 315aedd47954..000000000000
--- a/pkgs/development/tools/solarus-quest-editor/default.nix
+++ /dev/null
@@ -1,86 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  fetchFromGitHub,
-  replaceVars,
-  cmake,
-  ninja,
-  luajit,
-  SDL2,
-  SDL2_image,
-  SDL2_ttf,
-  physfs,
-  openal,
-  libmodplug,
-  libvorbis,
-  solarus,
-  glm,
-  qt6Packages,
-}:
-
-let
-  qlementine-src = fetchFromGitHub {
-    owner = "oclero";
-    repo = "qlementine";
-    tag = "v1.2.0";
-    hash = "sha256-25PKOpQl3IkBXX14gt8KKYXXJKeutQ75O7BftEqCAxk=";
-  };
-
-  inherit (qt6Packages)
-    qtbase
-    qttools
-    wrapQtAppsHook
-    ;
-in
-stdenv.mkDerivation rec {
-  pname = "solarus-quest-editor";
-  version = "2.0.0";
-
-  src = fetchFromGitLab {
-    owner = "solarus-games";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-GTslxValldReWGb3x67zRPrvQUuCO/HQSXOEQlJfAmw=";
-  };
-
-  patches = [
-    (replaceVars ./qlementine-src.patch { inherit qlementine-src; })
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    qttools
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    luajit
-    SDL2
-    SDL2_image
-    SDL2_ttf
-    physfs
-    openal
-    libmodplug
-    libvorbis
-    solarus
-    qtbase
-    glm
-  ];
-
-  meta = with lib; {
-    description = "Editor for the Zelda-like ARPG game engine, Solarus";
-    mainProgram = "solarus-editor";
-    longDescription = ''
-      Solarus is a game engine for Zelda-like ARPG games written in lua.
-      Many full-fledged games have been writen for the engine.
-      Games can be created easily using the editor.
-    '';
-    homepage = "https://www.solarus-games.org";
-    license = licenses.gpl3;
-    maintainers = [ ];
-    platforms = platforms.linux;
-  };
-
-}
diff --git a/pkgs/development/tools/solarus-quest-editor/qlementine-src.patch b/pkgs/development/tools/solarus-quest-editor/qlementine-src.patch
deleted file mode 100644
index a19cc2538f9d..000000000000
--- a/pkgs/development/tools/solarus-quest-editor/qlementine-src.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/cmake/AddDependencies.cmake b/cmake/AddDependencies.cmake
-index 8272d14..054c079 100644
---- a/cmake/AddDependencies.cmake
-+++ b/cmake/AddDependencies.cmake
-@@ -51,7 +51,6 @@ endif()
- include(FetchContent)
- FetchContent_Declare(
-   qlementine
--  GIT_REPOSITORY https://github.com/oclero/qlementine.git
--  GIT_TAG        v1.2.0
-+  SOURCE_DIR "@qlementine-src@"
- )
- FetchContent_MakeAvailable(qlementine)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9ced05d1b177..ac3c9306bb3f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15289,9 +15289,6 @@ with pkgs;
     lua = lua5_1;
   };
 
-  # solarus and solarus-quest-editor must use the same version of Qt.
-  solarus-quest-editor = callPackage ../development/tools/solarus-quest-editor { };
-
   # You still can override by passing more arguments.
   spring = callPackage ../games/spring { asciidoc = asciidoc-full; };
 
