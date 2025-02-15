From: "leiserfg" <leiserfg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] glslviewer: move to by-name
Date: Sat, 15 Feb 2025 21:31:22 +0000
Message-ID: <382417.patch.ea62453637aa@nixpkgs.nixlore.dev>
In-Reply-To: <382417@nixpkgs.nixlore.dev>
References: <382417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382417/commits/ea62453637aa699de9bb81beadfb1d47189baf4b
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glslviewer/package.nix        | 52 +++++++++++++++++++
 pkgs/development/tools/glslviewer/default.nix | 52 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 53 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/by-name/gl/glslviewer/package.nix
 delete mode 100644 pkgs/development/tools/glslviewer/default.nix

diff --git a/pkgs/by-name/gl/glslviewer/package.nix b/pkgs/by-name/gl/glslviewer/package.nix
new file mode 100644
index 000000000000..0f7e52074f3a
--- /dev/null
+++ b/pkgs/by-name/gl/glslviewer/package.nix
@@ -0,0 +1,52 @@
+{
+  stdenv,
+  cmake,
+  ninja,
+  lib,
+  fetchFromGitHub,
+  pkg-config,
+  ffmpeg,
+  ncurses,
+  glfw,
+  Cocoa,
+}:
+stdenv.mkDerivation rec {
+  pname = "glslviewer";
+  version = "3.2.4";
+  src = fetchFromGitHub {
+    owner = "patriciogonzalezvivo";
+    repo = "glslViewer";
+    fetchSubmodules = true;
+    rev = version;
+    hash = "sha256-Ve3wmX5+kABCu8IRe4ySrwsBJm47g1zvMqDbqrpQl88=";
+  };
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+  ];
+  buildInputs = [
+    ncurses
+    ffmpeg
+    glfw
+  ] ++ lib.optional stdenv.hostPlatform.isDarwin Cocoa;
+
+  # This CMakeLists builds a version of glfw that does not work in wayland
+  patchPhase = ''
+    echo "" > ./deps/vera/deps/CMakeLists.txt
+  '';
+
+  meta = with lib; {
+    description = "Live GLSL coding renderer";
+    homepage = "https://patriciogonzalezvivo.com/2015/glslViewer/";
+    license = licenses.bsd3;
+    maintainers = [
+      maintainers.hodapp
+      maintainers.leiserfg
+    ];
+    platforms = platforms.unix;
+    mainProgram = "glslViewer";
+    # never built on aarch64-darwin since first introduction in nixpkgs
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+}
diff --git a/pkgs/development/tools/glslviewer/default.nix b/pkgs/development/tools/glslviewer/default.nix
deleted file mode 100644
index 0f7e52074f3a..000000000000
--- a/pkgs/development/tools/glslviewer/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  stdenv,
-  cmake,
-  ninja,
-  lib,
-  fetchFromGitHub,
-  pkg-config,
-  ffmpeg,
-  ncurses,
-  glfw,
-  Cocoa,
-}:
-stdenv.mkDerivation rec {
-  pname = "glslviewer";
-  version = "3.2.4";
-  src = fetchFromGitHub {
-    owner = "patriciogonzalezvivo";
-    repo = "glslViewer";
-    fetchSubmodules = true;
-    rev = version;
-    hash = "sha256-Ve3wmX5+kABCu8IRe4ySrwsBJm47g1zvMqDbqrpQl88=";
-  };
-  nativeBuildInputs = [
-    cmake
-    ninja
-    pkg-config
-  ];
-  buildInputs = [
-    ncurses
-    ffmpeg
-    glfw
-  ] ++ lib.optional stdenv.hostPlatform.isDarwin Cocoa;
-
-  # This CMakeLists builds a version of glfw that does not work in wayland
-  patchPhase = ''
-    echo "" > ./deps/vera/deps/CMakeLists.txt
-  '';
-
-  meta = with lib; {
-    description = "Live GLSL coding renderer";
-    homepage = "https://patriciogonzalezvivo.com/2015/glslViewer/";
-    license = licenses.bsd3;
-    maintainers = [
-      maintainers.hodapp
-      maintainers.leiserfg
-    ];
-    platforms = platforms.unix;
-    mainProgram = "glslViewer";
-    # never built on aarch64-darwin since first introduction in nixpkgs
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 966a08bebffb..90d09c08334b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2235,7 +2235,7 @@ with pkgs;
 
   ghidra-bin = callPackage ../tools/security/ghidra { };
 
-  glslviewer = callPackage ../development/tools/glslviewer {
+  glslviewer = callPackage ../by-name/gl/glslviewer/package.nix {
     inherit (darwin.apple_sdk.frameworks) Cocoa;
   };
 
