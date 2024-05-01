From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/49] SDL_Pango: refactor
Date: Wed, 01 May 2024 22:02:00 +0000
Message-ID: <308379.patch.0ae60219f1f2@nixpkgs.nixlore.dev>
In-Reply-To: <308379@nixpkgs.nixlore.dev>
References: <308379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308379/commits/0ae60219f1f2676f3e1a72511b49ce77ac6f2837
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- finalAttrs
- no nested with
- sdl team
---
 pkgs/by-name/sd/SDL_Pango/0001-fixes.patch | 148 +++++++++++++++++++++
 pkgs/by-name/sd/SDL_Pango/fixes.patch      | 148 ---------------------
 pkgs/by-name/sd/SDL_Pango/package.nix      |  56 +++++---
 3 files changed, 188 insertions(+), 164 deletions(-)
 create mode 100644 pkgs/by-name/sd/SDL_Pango/0001-fixes.patch
 delete mode 100644 pkgs/by-name/sd/SDL_Pango/fixes.patch

diff --git a/pkgs/by-name/sd/SDL_Pango/0001-fixes.patch b/pkgs/by-name/sd/SDL_Pango/0001-fixes.patch
new file mode 100644
index 000000000000..9703c0d4918f
--- /dev/null
+++ b/pkgs/by-name/sd/SDL_Pango/0001-fixes.patch
@@ -0,0 +1,148 @@
+diff --git a/SDL_Pango.pc.in b/SDL_Pango.pc.in
+index 750d091..3af38ff 100644
+--- a/SDL_Pango.pc.in
++++ b/SDL_Pango.pc.in
+@@ -6,6 +6,6 @@ includedir=@includedir@
+ Name: SDL_Pango
+ Description: SDL library for internationalized text rendering
+ Version: @VERSION@
+-Requires: pango
++Requires: pango pangoft2
+ Libs: -L${libdir} -lSDL_Pango
+ Cflags: -I${includedir}
+\ No newline at end of file
+diff --git a/src/SDL_Pango.c b/src/SDL_Pango.c
+index b969bc1..cc2c3f5 100644
+--- a/src/SDL_Pango.c
++++ b/src/SDL_Pango.c
+@@ -231,6 +231,41 @@
+ 
+ #include "SDL_Pango.h"
+ 
++const SDLPango_Matrix _MATRIX_WHITE_BACK
++    = {255, 0, 0, 0,
++       255, 0, 0, 0,
++       255, 0, 0, 0,
++       255, 255, 0, 0,};
++const SDLPango_Matrix *MATRIX_WHITE_BACK = &_MATRIX_WHITE_BACK;
++
++const SDLPango_Matrix _MATRIX_BLACK_BACK
++    = {0, 255, 0, 0,
++       0, 255, 0, 0,
++       0, 255, 0, 0,
++       255, 255, 0, 0,};
++const SDLPango_Matrix *MATRIX_BLACK_BACK = &_MATRIX_BLACK_BACK;
++
++const SDLPango_Matrix _MATRIX_TRANSPARENT_BACK_BLACK_LETTER
++    = {0, 0, 0, 0,
++       0, 0, 0, 0,
++       0, 0, 0, 0,
++       0, 255, 0, 0,};
++const SDLPango_Matrix *MATRIX_TRANSPARENT_BACK_BLACK_LETTER = &_MATRIX_TRANSPARENT_BACK_BLACK_LETTER;
++
++const SDLPango_Matrix _MATRIX_TRANSPARENT_BACK_WHITE_LETTER
++    = {255, 255, 0, 0,
++       255, 255, 0, 0,
++       255, 255, 0, 0,
++       0, 255, 0, 0,};
++const SDLPango_Matrix *MATRIX_TRANSPARENT_BACK_WHITE_LETTER = &_MATRIX_TRANSPARENT_BACK_WHITE_LETTER;
++
++const SDLPango_Matrix _MATRIX_TRANSPARENT_BACK_TRANSPARENT_LETTER
++    = {255, 255, 0, 0,
++       255, 255, 0, 0,
++       255, 255, 0, 0,
++       0, 0, 0, 0,};
++const SDLPango_Matrix *MATRIX_TRANSPARENT_BACK_TRANSPARENT_LETTER = &_MATRIX_TRANSPARENT_BACK_TRANSPARENT_LETTER;
++
+ //! non-zero if initialized
+ static int IS_INITIALIZED = 0;
+ 
+diff --git a/src/SDL_Pango.h b/src/SDL_Pango.h
+index 6ebdf78..b7e5e58 100644
+--- a/src/SDL_Pango.h
++++ b/src/SDL_Pango.h
+@@ -47,57 +47,32 @@ typedef struct _SDLPango_Matrix {
+     Uint8 m[4][4];  /*! Matrix variables */
+ } SDLPango_Matrix;
+ 
+-const SDLPango_Matrix _MATRIX_WHITE_BACK
+-    = {255, 0, 0, 0,
+-       255, 0, 0, 0,
+-       255, 0, 0, 0,
+-       255, 255, 0, 0,};
+ 
+ /*!
+     Specifies white back and black letter.
+ */
+-const SDLPango_Matrix *MATRIX_WHITE_BACK = &_MATRIX_WHITE_BACK;
++extern const SDLPango_Matrix *MATRIX_WHITE_BACK;
+ 
+-const SDLPango_Matrix _MATRIX_BLACK_BACK
+-    = {0, 255, 0, 0,
+-       0, 255, 0, 0,
+-       0, 255, 0, 0,
+-       255, 255, 0, 0,};
+ /*!
+     Specifies black back and white letter.
+ */
+-const SDLPango_Matrix *MATRIX_BLACK_BACK = &_MATRIX_BLACK_BACK;
++extern const SDLPango_Matrix *MATRIX_BLACK_BACK;
+ 
+-const SDLPango_Matrix _MATRIX_TRANSPARENT_BACK_BLACK_LETTER
+-    = {0, 0, 0, 0,
+-       0, 0, 0, 0,
+-       0, 0, 0, 0,
+-       0, 255, 0, 0,};
+ /*!
+     Specifies transparent back and black letter.
+ */
+-const SDLPango_Matrix *MATRIX_TRANSPARENT_BACK_BLACK_LETTER = &_MATRIX_TRANSPARENT_BACK_BLACK_LETTER;
++extern const SDLPango_Matrix *MATRIX_TRANSPARENT_BACK_BLACK_LETTER;
+ 
+-const SDLPango_Matrix _MATRIX_TRANSPARENT_BACK_WHITE_LETTER
+-    = {255, 255, 0, 0,
+-       255, 255, 0, 0,
+-       255, 255, 0, 0,
+-       0, 255, 0, 0,};
+ /*!
+     Specifies transparent back and white letter.
+ */
+-const SDLPango_Matrix *MATRIX_TRANSPARENT_BACK_WHITE_LETTER = &_MATRIX_TRANSPARENT_BACK_WHITE_LETTER;
++extern const SDLPango_Matrix *MATRIX_TRANSPARENT_BACK_WHITE_LETTER;
+ 
+-const SDLPango_Matrix _MATRIX_TRANSPARENT_BACK_TRANSPARENT_LETTER
+-    = {255, 255, 0, 0,
+-       255, 255, 0, 0,
+-       255, 255, 0, 0,
+-       0, 0, 0, 0,};
+ /*!
+     Specifies transparent back and transparent letter.
+     This is useful for KARAOKE like rendering.
+ */
+-const SDLPango_Matrix *MATRIX_TRANSPARENT_BACK_TRANSPARENT_LETTER = &_MATRIX_TRANSPARENT_BACK_TRANSPARENT_LETTER;
++extern const SDLPango_Matrix *MATRIX_TRANSPARENT_BACK_TRANSPARENT_LETTER;
+ 
+ /*!
+     Specifies direction of text. See Pango reference for detail
+@@ -186,7 +161,8 @@ extern DECLSPEC void SDLCALL SDLPango_SetBaseDirection(
+     SDLPango_Direction direction);
+ 
+ 
+-#ifdef __FT2_BUILD_UNIX_H__
++
++#ifdef __PANGO_H__
+ 
+ extern DECLSPEC void SDLCALL SDLPango_CopyFTBitmapToSurface(
+     const FT_Bitmap *bitmap,
+@@ -194,11 +170,8 @@ extern DECLSPEC void SDLCALL SDLPango_CopyFTBitmapToSurface(
+     const SDLPango_Matrix *matrix,
+     SDL_Rect *rect);
+ 
+-#endif	/* __FT2_BUILD_UNIX_H__ */
+ 
+ 
+-#ifdef __PANGO_H__
+-
+ extern DECLSPEC PangoFontMap* SDLCALL SDLPango_GetPangoFontMap(
+     SDLPango_Context *context);
+ 
diff --git a/pkgs/by-name/sd/SDL_Pango/fixes.patch b/pkgs/by-name/sd/SDL_Pango/fixes.patch
deleted file mode 100644
index 9703c0d4918f..000000000000
--- a/pkgs/by-name/sd/SDL_Pango/fixes.patch
+++ /dev/null
@@ -1,148 +0,0 @@
-diff --git a/SDL_Pango.pc.in b/SDL_Pango.pc.in
-index 750d091..3af38ff 100644
---- a/SDL_Pango.pc.in
-+++ b/SDL_Pango.pc.in
-@@ -6,6 +6,6 @@ includedir=@includedir@
- Name: SDL_Pango
- Description: SDL library for internationalized text rendering
- Version: @VERSION@
--Requires: pango
-+Requires: pango pangoft2
- Libs: -L${libdir} -lSDL_Pango
- Cflags: -I${includedir}
-\ No newline at end of file
-diff --git a/src/SDL_Pango.c b/src/SDL_Pango.c
-index b969bc1..cc2c3f5 100644
---- a/src/SDL_Pango.c
-+++ b/src/SDL_Pango.c
-@@ -231,6 +231,41 @@
- 
- #include "SDL_Pango.h"
- 
-+const SDLPango_Matrix _MATRIX_WHITE_BACK
-+    = {255, 0, 0, 0,
-+       255, 0, 0, 0,
-+       255, 0, 0, 0,
-+       255, 255, 0, 0,};
-+const SDLPango_Matrix *MATRIX_WHITE_BACK = &_MATRIX_WHITE_BACK;
-+
-+const SDLPango_Matrix _MATRIX_BLACK_BACK
-+    = {0, 255, 0, 0,
-+       0, 255, 0, 0,
-+       0, 255, 0, 0,
-+       255, 255, 0, 0,};
-+const SDLPango_Matrix *MATRIX_BLACK_BACK = &_MATRIX_BLACK_BACK;
-+
-+const SDLPango_Matrix _MATRIX_TRANSPARENT_BACK_BLACK_LETTER
-+    = {0, 0, 0, 0,
-+       0, 0, 0, 0,
-+       0, 0, 0, 0,
-+       0, 255, 0, 0,};
-+const SDLPango_Matrix *MATRIX_TRANSPARENT_BACK_BLACK_LETTER = &_MATRIX_TRANSPARENT_BACK_BLACK_LETTER;
-+
-+const SDLPango_Matrix _MATRIX_TRANSPARENT_BACK_WHITE_LETTER
-+    = {255, 255, 0, 0,
-+       255, 255, 0, 0,
-+       255, 255, 0, 0,
-+       0, 255, 0, 0,};
-+const SDLPango_Matrix *MATRIX_TRANSPARENT_BACK_WHITE_LETTER = &_MATRIX_TRANSPARENT_BACK_WHITE_LETTER;
-+
-+const SDLPango_Matrix _MATRIX_TRANSPARENT_BACK_TRANSPARENT_LETTER
-+    = {255, 255, 0, 0,
-+       255, 255, 0, 0,
-+       255, 255, 0, 0,
-+       0, 0, 0, 0,};
-+const SDLPango_Matrix *MATRIX_TRANSPARENT_BACK_TRANSPARENT_LETTER = &_MATRIX_TRANSPARENT_BACK_TRANSPARENT_LETTER;
-+
- //! non-zero if initialized
- static int IS_INITIALIZED = 0;
- 
-diff --git a/src/SDL_Pango.h b/src/SDL_Pango.h
-index 6ebdf78..b7e5e58 100644
---- a/src/SDL_Pango.h
-+++ b/src/SDL_Pango.h
-@@ -47,57 +47,32 @@ typedef struct _SDLPango_Matrix {
-     Uint8 m[4][4];  /*! Matrix variables */
- } SDLPango_Matrix;
- 
--const SDLPango_Matrix _MATRIX_WHITE_BACK
--    = {255, 0, 0, 0,
--       255, 0, 0, 0,
--       255, 0, 0, 0,
--       255, 255, 0, 0,};
- 
- /*!
-     Specifies white back and black letter.
- */
--const SDLPango_Matrix *MATRIX_WHITE_BACK = &_MATRIX_WHITE_BACK;
-+extern const SDLPango_Matrix *MATRIX_WHITE_BACK;
- 
--const SDLPango_Matrix _MATRIX_BLACK_BACK
--    = {0, 255, 0, 0,
--       0, 255, 0, 0,
--       0, 255, 0, 0,
--       255, 255, 0, 0,};
- /*!
-     Specifies black back and white letter.
- */
--const SDLPango_Matrix *MATRIX_BLACK_BACK = &_MATRIX_BLACK_BACK;
-+extern const SDLPango_Matrix *MATRIX_BLACK_BACK;
- 
--const SDLPango_Matrix _MATRIX_TRANSPARENT_BACK_BLACK_LETTER
--    = {0, 0, 0, 0,
--       0, 0, 0, 0,
--       0, 0, 0, 0,
--       0, 255, 0, 0,};
- /*!
-     Specifies transparent back and black letter.
- */
--const SDLPango_Matrix *MATRIX_TRANSPARENT_BACK_BLACK_LETTER = &_MATRIX_TRANSPARENT_BACK_BLACK_LETTER;
-+extern const SDLPango_Matrix *MATRIX_TRANSPARENT_BACK_BLACK_LETTER;
- 
--const SDLPango_Matrix _MATRIX_TRANSPARENT_BACK_WHITE_LETTER
--    = {255, 255, 0, 0,
--       255, 255, 0, 0,
--       255, 255, 0, 0,
--       0, 255, 0, 0,};
- /*!
-     Specifies transparent back and white letter.
- */
--const SDLPango_Matrix *MATRIX_TRANSPARENT_BACK_WHITE_LETTER = &_MATRIX_TRANSPARENT_BACK_WHITE_LETTER;
-+extern const SDLPango_Matrix *MATRIX_TRANSPARENT_BACK_WHITE_LETTER;
- 
--const SDLPango_Matrix _MATRIX_TRANSPARENT_BACK_TRANSPARENT_LETTER
--    = {255, 255, 0, 0,
--       255, 255, 0, 0,
--       255, 255, 0, 0,
--       0, 0, 0, 0,};
- /*!
-     Specifies transparent back and transparent letter.
-     This is useful for KARAOKE like rendering.
- */
--const SDLPango_Matrix *MATRIX_TRANSPARENT_BACK_TRANSPARENT_LETTER = &_MATRIX_TRANSPARENT_BACK_TRANSPARENT_LETTER;
-+extern const SDLPango_Matrix *MATRIX_TRANSPARENT_BACK_TRANSPARENT_LETTER;
- 
- /*!
-     Specifies direction of text. See Pango reference for detail
-@@ -186,7 +161,8 @@ extern DECLSPEC void SDLCALL SDLPango_SetBaseDirection(
-     SDLPango_Direction direction);
- 
- 
--#ifdef __FT2_BUILD_UNIX_H__
-+
-+#ifdef __PANGO_H__
- 
- extern DECLSPEC void SDLCALL SDLPango_CopyFTBitmapToSurface(
-     const FT_Bitmap *bitmap,
-@@ -194,11 +170,8 @@ extern DECLSPEC void SDLCALL SDLPango_CopyFTBitmapToSurface(
-     const SDLPango_Matrix *matrix,
-     SDL_Rect *rect);
- 
--#endif	/* __FT2_BUILD_UNIX_H__ */
- 
- 
--#ifdef __PANGO_H__
--
- extern DECLSPEC PangoFontMap* SDLCALL SDLPango_GetPangoFontMap(
-     SDLPango_Context *context);
- 
diff --git a/pkgs/by-name/sd/SDL_Pango/package.nix b/pkgs/by-name/sd/SDL_Pango/package.nix
index e24af838c65e..8c4160d98684 100644
--- a/pkgs/by-name/sd/SDL_Pango/package.nix
+++ b/pkgs/by-name/sd/SDL_Pango/package.nix
@@ -1,33 +1,57 @@
-{ lib, stdenv, fetchpatch, fetchurl, SDL, autoreconfHook, pango, pkg-config }:
+{
+  lib,
+  SDL,
+  autoreconfHook,
+  fetchpatch,
+  fetchurl,
+  pango,
+  pkg-config,
+  stdenv,
+  # Boolean flags
+  enableSdltest ? (!stdenv.isDarwin),
+}:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "SDL_Pango";
   version = "0.1.2";
 
   src = fetchurl {
-    url = "mirror://sourceforge/sdlpango/${pname}-${version}.tar.gz";
-    sha256 = "197baw1dsg0p4pljs5k0fshbyki00r4l49m1drlpqw6ggawx6xbz";
+    url = "mirror://sourceforge/sdlpango/SDL_Pango-${finalAttrs.version}.tar.gz";
+    hash = "sha256-f3XTuXrPcHxpbqEmQkkGIE6/oHZgFi3pJRc83QJX66Q=";
   };
 
   patches = [
     (fetchpatch {
+      name = "0000-api_additions.patch";
       url = "https://sources.debian.org/data/main/s/sdlpango/0.1.2-6/debian/patches/api_additions.patch";
-      sha256 = "00p5ry5gd3ixm257p9i2c4jg0qj8ipk8nf56l7c9fma8id3zxyld";
+      hash = "sha256-jfr+R4tIVZfYoaY4i+aNSGLwJGEipnuKqD2O9orP5QI=";
     })
-    ./fixes.patch
+    ./0001-fixes.patch
   ];
 
-  preConfigure = "autoreconf -i -f";
-  configureFlags = lib.optional stdenv.isDarwin "--disable-sdltest";
+  nativeBuildInputs = [
+    SDL
+    autoreconfHook
+    pkg-config
+  ];
 
-  nativeBuildInputs = [ pkg-config autoreconfHook ];
-  buildInputs = [ SDL pango ];
+  buildInputs = [
+    SDL
+    pango
+  ];
 
-  meta = with lib; {
-    description = "Connects the Pango rendering engine to SDL";
-    license = licenses.lgpl21Plus;
-    platforms = platforms.all;
+  configureFlags = [
+    (lib.enableFeature enableSdltest "sdltest")
+  ];
+
+  strictDeps = true;
+
+  meta = {
     homepage = "https://sdlpango.sourceforge.net/";
-    maintainers = with maintainers; [ puckipedia ];
+    description = "Connects the Pango rendering engine to SDL";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = lib.teams.sdl.members
+                  ++ (with lib.maintainers; [ puckipedia ]);
+    inherit (SDL.meta) platforms;
   };
-}
+})
