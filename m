From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "renpy: drop `RENPY_DEPS_INSTALL`"
Date: Mon, 05 May 2025 20:08:51 +0000
Message-ID: <404470.patch.56ce09c86c9d@nixpkgs.nixlore.dev>
In-Reply-To: <404470@nixpkgs.nixlore.dev>
References: <404470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404470/commits/56ce09c86c9dee92aedfa73febcfe47fc3171223
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit d151e48c63c36ee9b4ec5eb3d07e1cda9cae9b55.

The commit dropping `RENPY_DEPS_INSTALL` support [1] is present only on
the master branch which is not yet released.

[1]:https://github.com/renpy/renpy/commit/f2d3e0d20e2e4267bf9ff0bd0d482f1fd4a5a2fc
---
 pkgs/by-name/re/renpy/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/re/renpy/package.nix b/pkgs/by-name/re/renpy/package.nix
index bdc76102fdc4..dc72a086f7e0 100644
--- a/pkgs/by-name/re/renpy/package.nix
+++ b/pkgs/by-name/re/renpy/package.nix
@@ -65,6 +65,20 @@ stdenv.mkDerivation (finalAttrs: {
       tkinter
     ]);
 
+  RENPY_DEPS_INSTALL = lib.concatStringsSep "::" [
+    ffmpeg.lib
+    freetype
+    fribidi
+    glew.dev
+    harfbuzz.dev
+    libGL
+    libGLU
+    libpng
+    SDL2
+    (lib.getDev SDL2)
+    zlib
+  ];
+
   enableParallelBuilding = true;
 
   patches = [
