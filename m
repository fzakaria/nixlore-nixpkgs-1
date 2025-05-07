From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pysdl2: exclude failing tests
Date: Wed, 07 May 2025 17:22:23 +0000
Message-ID: <404988.patch.51a9830754c5@nixpkgs.nixlore.dev>
In-Reply-To: <404988@nixpkgs.nixlore.dev>
References: <404988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404988/commits/51a9830754c59eb53a3cffbcf9e588db5dbc1b4c
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysdl2/default.nix         | 27 +++----------------
 1 file changed, 4 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/pysdl2/default.nix b/pkgs/development/python-modules/pysdl2/default.nix
index b362bb1861e1..41320ca8b5b8 100644
--- a/pkgs/development/python-modules/pysdl2/default.nix
+++ b/pkgs/development/python-modules/pysdl2/default.nix
@@ -82,29 +82,10 @@ buildPythonPackage rec {
     # GetPrefPath for OrgName/AppName is None
     "test_SDL_GetPrefPath"
 
-    # broken with sdl2-compat
-    "test_SDL_AddDelHintCallback"
-    "test_SDL_HasIntersectionF"
-    "test_SDL_IntersectFRect"
-    "test_SDL_UnionFRect"
-    "test_SDL_EncloseFPoints"
-    "test_SDL_IntersectFRectAndLine"
-    "test_SDL_GetSetTextureScaleMode"
-    "test_init"
-    "test_logical_size"
-    "test_copy"
-
-    # sdl2-compat fails on these in our build sandbox
-    "test_create_sprite"
-    "test_create_software_sprite"
-    "test_create_texture_sprite"
-    "test_from_image"
-    "test_from_surface"
-    "test_from_text"
-
-    "test_SDL_Init"
-    "test_SDL_InitSubSystem"
-    "test_SDL_SetWindowIcon"
+    # TODO: Remove once sdl2-compat is updated to 2.32.56
+    "test_SDL_SetWindowDisplayMode"
+    "test_SDL_SetWindowFullscreen"
+    "test_SDL_GetPlatform"
   ];
 
   meta = {
