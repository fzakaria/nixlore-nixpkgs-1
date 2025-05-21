From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] pygame: migrate to sdl2-compat
Date: Wed, 21 May 2025 18:22:10 +0000
Message-ID: <409503.patch.09457cb230ad@nixpkgs.nixlore.dev>
In-Reply-To: <409503@nixpkgs.nixlore.dev>
References: <409503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409503/commits/09457cb230ad481462a02a170ddaae06b32cd254
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
(cherry picked from commit 99ecf06993b1513249851a6cbaaf8be31022a462)
---
 ...Use-SDL_HasSurfaceRLE-when-available.patch | 54 +++++++++++++++++++
 ...t-touch-devices-support-get_num_fing.patch | 29 ++++++++++
 .../pygame/adapt-to-sdl3-format-message.patch | 14 +++++
 .../python-modules/pygame/default.nix         | 26 +++++----
 .../pygame/skip-rle-tests.patch               | 20 +++++++
 5 files changed, 134 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/development/python-modules/pygame/0001-Use-SDL_HasSurfaceRLE-when-available.patch
 create mode 100644 pkgs/development/python-modules/pygame/0002-Don-t-assume-that-touch-devices-support-get_num_fing.patch
 create mode 100644 pkgs/development/python-modules/pygame/adapt-to-sdl3-format-message.patch
 create mode 100644 pkgs/development/python-modules/pygame/skip-rle-tests.patch

diff --git a/pkgs/development/python-modules/pygame/0001-Use-SDL_HasSurfaceRLE-when-available.patch b/pkgs/development/python-modules/pygame/0001-Use-SDL_HasSurfaceRLE-when-available.patch
new file mode 100644
index 000000000000..d37d5ade5dff
--- /dev/null
+++ b/pkgs/development/python-modules/pygame/0001-Use-SDL_HasSurfaceRLE-when-available.patch
@@ -0,0 +1,54 @@
+From fb4a3d427898ed0a1fcf1e6795584a5a66a9cb3b Mon Sep 17 00:00:00 2001
+From: Marcin Serwin <marcin@serwin.dev>
+Date: Thu, 15 May 2025 18:24:56 +0200
+Subject: [PATCH 1/2] Use SDL_HasSurfaceRLE when available
+
+The hack does not work with sdl2-compat due to a different surface
+internals.
+
+Signed-off-by: Marcin Serwin <marcin@serwin.dev>
+---
+ src_c/surface.c | 6 ++++++
+ 1 file changed, 6 insertions(+)
+
+diff --git a/src_c/surface.c b/src_c/surface.c
+index 958ce43f..ee9991fb 100644
+--- a/src_c/surface.c
++++ b/src_c/surface.c
+@@ -63,6 +63,7 @@ typedef struct pg_bufferinternal_s {
+     Py_ssize_t mem[6];      /* Enough memory for dim 3 shape and strides  */
+ } pg_bufferinternal;
+ 
++#if !SDL_VERSION_ATLEAST(2, 0, 14)
+ /* copy of SDL Blit mapping definitions to enable pointer casting hack
+    for checking state of the SDL_COPY_RLE_DESIRED flag */
+ #define PGS_COPY_RLE_DESIRED 0x00001000
+@@ -97,6 +98,9 @@ typedef struct pg_BlitMap {
+     Uint32 src_palette_version;
+ } pg_BlitMap;
+ /* end PGS_COPY_RLE_DESIRED hack definitions */
++#else
++#define pg_HasSurfaceRLE SDL_HasSurfaceRLE
++#endif
+ 
+ int
+ pgSurface_Blit(pgSurfaceObject *dstobj, pgSurfaceObject *srcobj,
+@@ -2212,6 +2216,7 @@ surf_scroll(PyObject *self, PyObject *args, PyObject *keywds)
+     Py_RETURN_NONE;
+ }
+ 
++#if !SDL_VERSION_ATLEAST(2, 0, 14)
+ int
+ pg_HasSurfaceRLE(SDL_Surface *surface)
+ {
+@@ -2230,6 +2235,7 @@ pg_HasSurfaceRLE(SDL_Surface *surface)
+ 
+     return SDL_TRUE;
+ }
++#endif
+ 
+ static int
+ _PgSurface_SrcAlpha(SDL_Surface *surf)
+-- 
+2.49.0
+
diff --git a/pkgs/development/python-modules/pygame/0002-Don-t-assume-that-touch-devices-support-get_num_fing.patch b/pkgs/development/python-modules/pygame/0002-Don-t-assume-that-touch-devices-support-get_num_fing.patch
new file mode 100644
index 000000000000..8e70cd5c6fdc
--- /dev/null
+++ b/pkgs/development/python-modules/pygame/0002-Don-t-assume-that-touch-devices-support-get_num_fing.patch
@@ -0,0 +1,29 @@
+From ca46aa2bea7a67fbac55d7228026623def0aca9d Mon Sep 17 00:00:00 2001
+From: Marcin Serwin <marcin@serwin.dev>
+Date: Fri, 16 May 2025 17:39:24 +0200
+Subject: [PATCH 2/2] Don't assume that touch devices support get_num_fingers
+
+Signed-off-by: Marcin Serwin <marcin@serwin.dev>
+---
+ test/touch_test.py | 5 ++++-
+ 1 file changed, 4 insertions(+), 1 deletion(-)
+
+diff --git a/test/touch_test.py b/test/touch_test.py
+index 259a2c70..e8e58161 100644
+--- a/test/touch_test.py
++++ b/test/touch_test.py
+@@ -30,7 +30,10 @@ class TouchTest(unittest.TestCase):
+ 
+     @unittest.skipIf(not has_touchdevice, "no touch devices found")
+     def test_num_fingers(self):
+-        touch.get_num_fingers(touch.get_device(0))
++        # sdl2-compat reports pens/styli as touch devices but they don't
++        # support get_num_fingers, they can be distinguished by negative id
++        if touch.get_device(0) >= 0:
++            touch.get_num_fingers(touch.get_device(0))
+ 
+     def test_num_fingers__invalid(self):
+         self.assertRaises(TypeError, touch.get_num_fingers, "test")
+-- 
+2.49.0
+
diff --git a/pkgs/development/python-modules/pygame/adapt-to-sdl3-format-message.patch b/pkgs/development/python-modules/pygame/adapt-to-sdl3-format-message.patch
new file mode 100644
index 000000000000..f8c0a98402b7
--- /dev/null
+++ b/pkgs/development/python-modules/pygame/adapt-to-sdl3-format-message.patch
@@ -0,0 +1,14 @@
+diff --git a/src_c/surface.c b/src_c/surface.c
+index ee9991fb..32c007bd 100644
+--- a/src_c/surface.c
++++ b/src_c/surface.c
+@@ -733,7 +733,8 @@ _raise_create_surface_error(void)
+ {
+     const char *msg = SDL_GetError();
+ 
+-    if (strcmp(msg, "Unknown pixel format") == 0)
++    if (strcmp(msg, "Unknown pixel format") == 0 ||
++        strcmp(msg, "Parameter 'format' is invalid") == 0)
+         return RAISE(PyExc_ValueError, "Invalid mask values");
+     return RAISE(pgExc_SDLError, msg);
+ }
diff --git a/pkgs/development/python-modules/pygame/default.nix b/pkgs/development/python-modules/pygame/default.nix
index ef53e32126bc..62e4bcba5dd0 100644
--- a/pkgs/development/python-modules/pygame/default.nix
+++ b/pkgs/development/python-modules/pygame/default.nix
@@ -12,7 +12,7 @@
   setuptools,
 
   # nativeBuildInputs
-  SDL2_classic,
+  SDL2,
   pkg-config,
 
   # buildInputs
@@ -21,9 +21,9 @@
   libpng,
   libX11,
   portmidi,
-  SDL2_classic_image,
-  SDL2_classic_mixer,
-  SDL2_classic_ttf,
+  SDL2_image,
+  SDL2_mixer,
+  SDL2_ttf,
 }:
 
 buildPythonPackage rec {
@@ -62,6 +62,14 @@ buildPythonPackage rec {
 
     # mixer queue test returns busy queue when it shouldn't
     ./skip-mixer-test.patch
+    # https://github.com/libsdl-org/sdl2-compat/issues/476
+    ./skip-rle-tests.patch
+    # https://github.com/libsdl-org/sdl2-compat/issues/489
+    ./adapt-to-sdl3-format-message.patch
+
+    # https://github.com/pygame/pygame/pull/4497
+    ./0001-Use-SDL_HasSurfaceRLE-when-available.patch
+    ./0002-Don-t-assume-that-touch-devices-support-get_num_fing.patch
   ];
 
   postPatch = ''
@@ -76,7 +84,7 @@ buildPythonPackage rec {
   ];
 
   nativeBuildInputs = [
-    SDL2_classic
+    SDL2
     pkg-config
   ];
 
@@ -86,10 +94,10 @@ buildPythonPackage rec {
     libpng
     libX11
     portmidi
-    SDL2_classic
-    (SDL2_classic_image.override { enableSTB = false; })
-    SDL2_classic_mixer
-    SDL2_classic_ttf
+    SDL2
+    (SDL2_image.override { enableSTB = false; })
+    SDL2_mixer
+    SDL2_ttf
   ];
 
   preConfigure = ''
diff --git a/pkgs/development/python-modules/pygame/skip-rle-tests.patch b/pkgs/development/python-modules/pygame/skip-rle-tests.patch
new file mode 100644
index 000000000000..d0792e0e0e92
--- /dev/null
+++ b/pkgs/development/python-modules/pygame/skip-rle-tests.patch
@@ -0,0 +1,20 @@
+diff --git a/test/surface_test.py b/test/surface_test.py
+index 4e4b5d4..ffc7ffb 100644
+--- a/test/surface_test.py
++++ b/test/surface_test.py
+@@ -375,6 +375,7 @@ class SurfaceTypeTest(unittest.TestCase):
+         self.assertTrue(s1.get_flags() & pygame.RLEACCELOK)
+         self.assertTrue(not s2.get_flags() & pygame.RLEACCELOK)
+ 
++    @unittest.skipIf(True, "https://github.com/libsdl-org/sdl2-compat/issues/476")
+     def test_solarwolf_rle_usage(self):
+         """Test for error/crash when calling set_colorkey() followed
+         by convert twice in succession. Code originally taken
+@@ -403,6 +404,7 @@ class SurfaceTypeTest(unittest.TestCase):
+         finally:
+             pygame.display.quit()
+ 
++    @unittest.skipIf(True, "https://github.com/libsdl-org/sdl2-compat/issues/476")
+     def test_solarwolf_rle_usage_2(self):
+         """Test for RLE status after setting alpha"""
+ 
