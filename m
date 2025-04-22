From: "Olivia Lee" <olivia@computer.surgery>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] piglit: unstable-2020-10-23 -> unstable-2025-04-15
Date: Tue, 22 Apr 2025 03:06:40 +0000
Message-ID: <400721.patch.b76ea55ad974@nixpkgs.nixlore.dev>
In-Reply-To: <400721@nixpkgs.nixlore.dev>
References: <400721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400721/commits/b76ea55ad9740b8d5bd796b18aeab18492a39c4c
X-GitHub-Login: olivia-fl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous version was not buildable against numpy 2.x, due to
<https://gitlab.freedesktop.org/mesa/piglit/-/merge_requests/927>.
---
 pkgs/by-name/pi/piglit/package.nix | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/piglit/package.nix b/pkgs/by-name/pi/piglit/package.nix
index 68d8920d3fe1..d1b0d5247156 100644
--- a/pkgs/by-name/pi/piglit/package.nix
+++ b/pkgs/by-name/pi/piglit/package.nix
@@ -3,6 +3,9 @@
   fetchFromGitLab,
   lib,
   cmake,
+  glslang,
+  libffi,
+  libgbm,
   libglut,
   libGL,
   libGLU,
@@ -11,8 +14,12 @@
   ninja,
   pkg-config,
   python3,
+  vulkan-loader,
   waffle,
   wayland,
+  wayland-protocols,
+  wayland-scanner,
+  libXau,
   libX11,
   libXrender,
   libxcb,
@@ -22,21 +29,25 @@
 
 stdenv.mkDerivation {
   pname = "piglit";
-  version = "unstable-2020-10-23";
+  version = "unstable-2025-04-15";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "mesa";
     repo = "piglit";
-    rev = "59e695c16fdcdd4ea4f16365f0e397a93cef7b80";
-    sha256 = "kx0+2Sdvdc3SbpAIl2OuGCWCpaLJC/7cXG+ZLvf92g8=";
+    rev = "d06f7bac988e67db53cbc05dc0b096b00856ab93";
+    hash = "sha256-bH9NjLEldlZwylq7S0q2vC5IQhUej0xZ6wD+mrWBK5A=";
   };
 
   buildInputs = [
+    glslang
+    libffi
+    libgbm
     libglut
     libGL
     libGLU
     libglvnd
+    libXau
     libX11
     libXrender
     libxcb
@@ -47,8 +58,11 @@ stdenv.mkDerivation {
         numpy
       ]
     ))
+    vulkan-loader
     waffle
     wayland
+    wayland-protocols
+    wayland-scanner
   ];
 
   nativeBuildInputs = [
