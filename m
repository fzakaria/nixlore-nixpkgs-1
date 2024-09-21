From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanoboyadvance: use cmake flag instead of patch for glad source
Date: Sat, 21 Sep 2024 21:45:19 +0000
Message-ID: <343588.patch.963b72c000a6@nixpkgs.nixlore.dev>
In-Reply-To: <343588@nixpkgs.nixlore.dev>
References: <343588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343588/commits/963b72c000a6d42bc4f81f49a3b86c8764eb0037
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../na/nanoboyadvance/dont-fetch-glad.patch   | 14 ------------
 pkgs/by-name/na/nanoboyadvance/package.nix    | 22 ++++++++-----------
 2 files changed, 9 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/by-name/na/nanoboyadvance/dont-fetch-glad.patch

diff --git a/pkgs/by-name/na/nanoboyadvance/dont-fetch-glad.patch b/pkgs/by-name/na/nanoboyadvance/dont-fetch-glad.patch
deleted file mode 100644
index efe9b59726ef..000000000000
--- a/pkgs/by-name/na/nanoboyadvance/dont-fetch-glad.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/src/platform/core/CMakeLists.txt b/src/platform/core/CMakeLists.txt
-index 2bc6d8c..3175c14 100644
---- a/src/platform/core/CMakeLists.txt
-+++ b/src/platform/core/CMakeLists.txt
-@@ -18,8 +18,7 @@ find_package(OpenGL REQUIRED)
- 
- include(FetchContent)
- FetchContent_Declare(glad
--  GIT_REPOSITORY https://github.com/Dav1dde/glad.git
--  GIT_TAG        adc3d7a1d704e099581ca25bc5bbdf728c2db67b # v2.0.5-2-gadc3d7a
-+  SOURCE_DIR @gladSrc@
-   SOURCE_SUBDIR  cmake
- )
- FetchContent_MakeAvailable(glad)
diff --git a/pkgs/by-name/na/nanoboyadvance/package.nix b/pkgs/by-name/na/nanoboyadvance/package.nix
index 48b7430774ad..576a517b8682 100644
--- a/pkgs/by-name/na/nanoboyadvance/package.nix
+++ b/pkgs/by-name/na/nanoboyadvance/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  substituteAll,
   cmake,
   python3Packages,
   libsForQt5,
@@ -12,6 +11,14 @@
   libunarr,
 }:
 
+let
+  gladSrc = fetchFromGitHub {
+    owner = "Dav1dde";
+    repo = "glad";
+    rev = "v2.0.5";
+    hash = "sha256-Ba7nbd0DxDHfNXXu9DLfnxTQTiJIQYSES9CP5Bfq4K0=";
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "nanoboyadvance";
   version = "1.8.1";
@@ -23,18 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-du3dPTg3OxNTWXDQo2m9W0rJxtrkn+lQSh/XGiu/eGg=";
   };
 
-  patches = [
-    (substituteAll {
-      src = ./dont-fetch-glad.patch;
-      gladSrc = fetchFromGitHub {
-        owner = "Dav1dde";
-        repo = "glad";
-        rev = "v2.0.5";
-        hash = "sha256-Ba7nbd0DxDHfNXXu9DLfnxTQTiJIQYSES9CP5Bfq4K0=";
-      };
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     python3Packages.jinja2
@@ -50,6 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_GLAD" "${gladSrc}")
     (lib.cmakeBool "USE_SYSTEM_FMT" true)
     (lib.cmakeBool "USE_SYSTEM_TOML11" true)
     (lib.cmakeBool "USE_SYSTEM_UNARR" true)
