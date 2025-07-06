From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] azahar: use system xbyak and dynarmic
Date: Sun, 06 Jul 2025 17:45:45 +0000
Message-ID: <422983.patch.a35da5b1b8b4@nixpkgs.nixlore.dev>
In-Reply-To: <422983@nixpkgs.nixlore.dev>
References: <422983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422983/commits/a35da5b1b8b4bb9a295d0e5ad752a0fb34eba949
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/az/azahar/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/az/azahar/package.nix b/pkgs/by-name/az/azahar/package.nix
index 91f5d5517cd8..200143df1ec8 100644
--- a/pkgs/by-name/az/azahar/package.nix
+++ b/pkgs/by-name/az/azahar/package.nix
@@ -6,6 +6,7 @@
   cryptopp,
   cpp-jwt,
   doxygen,
+  dynarmic,
   enet,
   fetchpatch,
   fetchzip,
@@ -27,12 +28,14 @@
   pipewire,
   pkg-config,
   portaudio,
+  robin-map,
   SDL2,
   sndio,
   spirv-tools,
   soundtouch,
   stdenv,
   vulkan-headers,
+  xbyak,
   xorg,
   zstd,
   enableQtTranslations ? true,
@@ -73,6 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
       catch2_3
       cryptopp
       cpp-jwt
+      dynarmic
       enet
       fmt
       ffmpeg_6-headless
@@ -89,6 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
       openssl
       pipewire
       portaudio
+      robin-map
       qt6.qtbase
       qt6.qtmultimedia
       qt6.qttools
@@ -98,6 +103,7 @@ stdenv.mkDerivation (finalAttrs: {
       sndio
       spirv-tools
       vulkan-headers
+      xbyak
       xorg.libX11
       xorg.libXext
       zstd
@@ -121,10 +127,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-    # Fix "file not found" bug when looking in var/empty instead of opt
-    mkdir externals/dynarmic/src/dynarmic/ir/var
-    ln -s ../opt externals/dynarmic/src/dynarmic/ir/var/empty
-
     # We already know the submodules are present
     substituteInPlace CMakeLists.txt \
       --replace-fail "check_submodules_present()" ""
@@ -136,10 +138,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (cmakeBool "USE_SYSTEM_LIBS" true)
-    (cmakeBool "DISABLE_SYSTEM_DYNARMIC" true)
     (cmakeBool "DISABLE_SYSTEM_LODEPNG" true)
     (cmakeBool "DISABLE_SYSTEM_VMA" true)
-    (cmakeBool "DISABLE_SYSTEM_XBYAK" true)
     (cmakeBool "ENABLE_QT_TRANSLATION" enableQtTranslations)
     (cmakeBool "ENABLE_CUBEB" enableCubeb)
     (cmakeBool "USE_DISCORD_PRESENCE" useDiscordRichPresence)
