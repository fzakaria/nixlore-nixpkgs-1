From: "Norma" <nta@refint.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] shadps4: 0.5.0-unstable-2025-01-20 -> 0.6.0-unstable-2025-03-07, add sdl3 to buildInputs
Date: Sat, 08 Mar 2025 19:17:53 +0000
Message-ID: <388273.patch.74a48e6fea2b@nixpkgs.nixlore.dev>
In-Reply-To: <388273@nixpkgs.nixlore.dev>
References: <388273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388273/commits/74a48e6fea2b34c60dcd667b6a243c21c393d180
X-GitHub-Login: nta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shadps4/laptop-controls.patch | 36 -------------------
 pkgs/by-name/sh/shadps4/package.nix           | 13 +++----
 2 files changed, 5 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/sh/shadps4/laptop-controls.patch

diff --git a/pkgs/by-name/sh/shadps4/laptop-controls.patch b/pkgs/by-name/sh/shadps4/laptop-controls.patch
deleted file mode 100644
index c0459d959d89..000000000000
--- a/pkgs/by-name/sh/shadps4/laptop-controls.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-From 0a93bc8850b4b1608d77b123cdb1875f60635e6d Mon Sep 17 00:00:00 2001
-From: OPNA2608 <opna2608@protonmail.com>
-Date: Sat, 7 Dec 2024 10:47:29 +0100
-Subject: [PATCH] Support keypad-less keyboards everywhere
-
----
- src/sdl_window.cpp | 7 -------
- 1 file changed, 7 deletions(-)
-
-diff --git a/src/sdl_window.cpp b/src/sdl_window.cpp
-index d95e8d63..ac8c5c72 100644
---- a/src/sdl_window.cpp
-+++ b/src/sdl_window.cpp
-@@ -174,19 +174,12 @@ void WindowSDL::OnResize() {
- }
- 
- void WindowSDL::OnKeyPress(const SDL_Event* event) {
--#ifdef __APPLE__
-     // Use keys that are more friendly for keyboards without a keypad.
-     // Once there are key binding options this won't be necessary.
-     constexpr SDL_Keycode CrossKey = SDLK_N;
-     constexpr SDL_Keycode CircleKey = SDLK_B;
-     constexpr SDL_Keycode SquareKey = SDLK_V;
-     constexpr SDL_Keycode TriangleKey = SDLK_C;
--#else
--    constexpr SDL_Keycode CrossKey = SDLK_KP_2;
--    constexpr SDL_Keycode CircleKey = SDLK_KP_6;
--    constexpr SDL_Keycode SquareKey = SDLK_KP_4;
--    constexpr SDL_Keycode TriangleKey = SDLK_KP_8;
--#endif
- 
-     auto button = OrbisPadButtonDataOffset::None;
-     Input::Axis axis = Input::Axis::AxisMax;
--- 
-2.47.0
-
diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
index 8ac3c120ee5b..98a9f313817d 100644
--- a/pkgs/by-name/sh/shadps4/package.nix
+++ b/pkgs/by-name/sh/shadps4/package.nix
@@ -24,6 +24,7 @@
   rapidjson,
   renderdoc,
   robin-map,
+  sdl3,
   sndio,
   stb,
   vulkan-headers,
@@ -37,21 +38,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shadps4";
-  version = "0.5.0-unstable-2025-01-20";
+  version = "0.6.0-unstable-2025-03-07";
 
   src = fetchFromGitHub {
     owner = "shadps4-emu";
     repo = "shadPS4";
-    rev = "95a30b2b3e1aa4e20c3db632955cc67bbded0fb1";
-    hash = "sha256-52BhGKSUv+9asACNkppxiNm3Gja7r3LcXOIwhQR5ALs=";
+    rev = "6b3746f3a688cd4c7c2acfbbe8238ebd97235d37";
+    hash = "sha256-j5gIrSmQsc7nbDJ0OeFPpauHBOCADFykN0RMjCA8P8A=";
     fetchSubmodules = true;
   };
 
-  patches = [
-    # Fix controls without a numpad
-    ./laptop-controls.patch
-  ];
-
   buildInputs = [
     alsa-lib
     boost
@@ -78,6 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     rapidjson
     renderdoc
     robin-map
+    sdl3
     sndio
     stb
     vulkan-headers
