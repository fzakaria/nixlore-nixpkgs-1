From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] torzu: remove old ffmpeg code
Date: Sun, 26 Jan 2025 18:30:25 +0000
Message-ID: <377059.patch.069a69ca406f@nixpkgs.nixlore.dev>
In-Reply-To: <377059@nixpkgs.nixlore.dev>
References: <377059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377059/commits/069a69ca406fd77a55a4b78d6a355e11ca7d4bdc
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/torzu/package.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/by-name/to/torzu/package.nix b/pkgs/by-name/to/torzu/package.nix
index 755c4b4d2cfb..1f918384b046 100644
--- a/pkgs/by-name/to/torzu/package.nix
+++ b/pkgs/by-name/to/torzu/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   SDL2,
-  autoconf,
   boost,
   catch2_3,
   cmake,
@@ -18,13 +17,11 @@
   glslang,
   libopus,
   libusb1,
-  libva,
   lz4,
   python3,
   unzip,
   nix-update-script,
   nlohmann_json,
-  nv-codec-headers-12,
   pkg-config,
   qt6,
   spirv-tools,
@@ -32,7 +29,6 @@
   vulkan-utility-libraries,
   vulkan-headers,
   vulkan-loader,
-  yasm,
   simpleini,
   zlib,
   vulkan-memory-allocator,
@@ -126,15 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
     # intentionally omitted: dynarmic - prefer vendored version for compatibility
     enet
 
-    # ffmpeg deps (also includes vendored)
-    # we do not use internal ffmpeg because cuda errors
-    autoconf
-    yasm
-    libva # for accelerated video decode on non-nvidia
-    nv-codec-headers-12 # for accelerated video decode on nvidia
     ffmpeg-headless
-    # end ffmpeg deps
-
     fmt
     # intentionally omitted: gamemode - loaded dynamically at runtime
     # intentionally omitted: httplib - upstream requires an older version than what we have
@@ -179,9 +167,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "YUZU_USE_EXTERNAL_VULKAN_UTILITY_LIBRARIES" false)
     (lib.cmakeBool "YUZU_USE_EXTERNAL_VULKAN_SPIRV_TOOLS" false)
 
-    # # don't use system ffmpeg, suyu uses internal APIs
-    # (lib.cmakeBool "YUZU_USE_BUNDLED_FFMPEG" true)
-
     # don't check for missing submodules
     (lib.cmakeBool "YUZU_CHECK_SUBMODULES" false)
 
