From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] renpy: don't use deprecated stubs on Darwin
Date: Mon, 05 May 2025 20:08:52 +0000
Message-ID: <404470.patch.c769907a4ede@nixpkgs.nixlore.dev>
In-Reply-To: <404470@nixpkgs.nixlore.dev>
References: <404470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404470/commits/c769907a4ede01a1006c63f9360f02ca3a909f3f
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renpy/package.nix | 30 +++++++++++++++++-------------
 1 file changed, 17 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/re/renpy/package.nix b/pkgs/by-name/re/renpy/package.nix
index dc72a086f7e0..51ef113f9f03 100644
--- a/pkgs/by-name/re/renpy/package.nix
+++ b/pkgs/by-name/re/renpy/package.nix
@@ -65,19 +65,23 @@ stdenv.mkDerivation (finalAttrs: {
       tkinter
     ]);
 
-  RENPY_DEPS_INSTALL = lib.concatStringsSep "::" [
-    ffmpeg.lib
-    freetype
-    fribidi
-    glew.dev
-    harfbuzz.dev
-    libGL
-    libGLU
-    libpng
-    SDL2
-    (lib.getDev SDL2)
-    zlib
-  ];
+  RENPY_DEPS_INSTALL = lib.concatStringsSep "::" (
+    [
+      ffmpeg.lib
+      freetype
+      fribidi
+      glew.dev
+      harfbuzz.dev
+      libpng
+      SDL2
+      (lib.getDev SDL2)
+      zlib
+    ]
+    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+      libGL
+      libGLU
+    ]
+  );
 
   enableParallelBuilding = true;
 
