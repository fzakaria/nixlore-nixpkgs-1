From: "leiserfg" <leiserfg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] glslviewer: refactor remove embeded glfw
Date: Sat, 15 Feb 2025 21:31:21 +0000
Message-ID: <382417.patch.d40fbfd397bf@nixpkgs.nixlore.dev>
In-Reply-To: <382417@nixpkgs.nixlore.dev>
References: <382417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382417/commits/d40fbfd397bfdfc01c7f7bbf2ec85b248bfa0765
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace the embeded glfw with our own, so the buiding is quicker and the
program runs nativelly in wayland (til now it ran via XWayland).
Add myself (leiserfg) as maintainer.
---
 pkgs/development/tools/glslviewer/default.nix | 26 ++++++++-----------
 1 file changed, 11 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/tools/glslviewer/default.nix b/pkgs/development/tools/glslviewer/default.nix
index dc2dc3f7c457..0f7e52074f3a 100644
--- a/pkgs/development/tools/glslviewer/default.nix
+++ b/pkgs/development/tools/glslviewer/default.nix
@@ -5,15 +5,9 @@
   lib,
   fetchFromGitHub,
   pkg-config,
-  libX11,
-  libXrandr,
-  libXinerama,
-  libXcursor,
-  libXi,
-  libXext,
-  libGLU,
   ffmpeg,
   ncurses,
+  glfw,
   Cocoa,
 }:
 stdenv.mkDerivation rec {
@@ -32,22 +26,24 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
   buildInputs = [
-    libX11
-    libXrandr
-    libXinerama
-    libXcursor
-    libXi
-    libXext
-    libGLU
     ncurses
     ffmpeg
+    glfw
   ] ++ lib.optional stdenv.hostPlatform.isDarwin Cocoa;
 
+  # This CMakeLists builds a version of glfw that does not work in wayland
+  patchPhase = ''
+    echo "" > ./deps/vera/deps/CMakeLists.txt
+  '';
+
   meta = with lib; {
     description = "Live GLSL coding renderer";
     homepage = "https://patriciogonzalezvivo.com/2015/glslViewer/";
     license = licenses.bsd3;
-    maintainers = [ maintainers.hodapp ];
+    maintainers = [
+      maintainers.hodapp
+      maintainers.leiserfg
+    ];
     platforms = platforms.unix;
     mainProgram = "glslViewer";
     # never built on aarch64-darwin since first introduction in nixpkgs
