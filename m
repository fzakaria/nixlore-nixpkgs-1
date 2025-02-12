From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sdl3: assert that wayland is built with opengl
Date: Wed, 12 Feb 2025 02:18:24 +0000
Message-ID: <381332.patch.c5fca56c9064@nixpkgs.nixlore.dev>
In-Reply-To: <381332@nixpkgs.nixlore.dev>
References: <381332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381332/commits/c5fca56c9064963bec9ad82396561049eed2cbd0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wayland support in SDL3 requires OpenGL. Without it the wayland support
is silently skipped in the built library.

(cherry picked from commit fd442c50f9514c3b778ed08034914d7064dc2f01)
---
 pkgs/by-name/sd/sdl3/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
index 08c70c9c1f8c..cd0691c13cbe 100644
--- a/pkgs/by-name/sd/sdl3/package.nix
+++ b/pkgs/by-name/sd/sdl3/package.nix
@@ -51,6 +51,10 @@
   x11Support ? !stdenv.hostPlatform.isAndroid && !stdenv.hostPlatform.isWindows,
 }:
 
+assert lib.assertMsg (
+  waylandSupport -> openglSupport
+) "SDL3 requires OpenGL support to enable Wayland";
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "sdl3";
   version = "3.2.2";
