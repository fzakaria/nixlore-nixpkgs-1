From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] azahar: refactor
Date: Sat, 10 May 2025 01:27:26 +0000
Message-ID: <405749.patch.50a7db7c2d75@nixpkgs.nixlore.dev>
In-Reply-To: <405749@nixpkgs.nixlore.dev>
References: <405749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405749/commits/50a7db7c2d75cd95b5e131216c58a4d024407110
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azahar/package.nix | 27 +++++++++------------------
 1 file changed, 9 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/az/azahar/package.nix b/pkgs/by-name/az/azahar/package.nix
index 46daa2984f37..fcc12be06c70 100644
--- a/pkgs/by-name/az/azahar/package.nix
+++ b/pkgs/by-name/az/azahar/package.nix
@@ -27,6 +27,7 @@
   pipewire,
   pkg-config,
   portaudio,
+  SDL2,
   sndio,
   spirv-tools,
   soundtouch,
@@ -34,10 +35,7 @@
   vulkan-headers,
   xorg,
   zstd,
-  enableSDL2 ? true,
-  SDL2,
-  enableQt ? true,
-  enableQtTranslations ? enableQt,
+  enableQtTranslations ? true,
   qt6,
   enableCubeb ? true,
   cubeb,
@@ -66,7 +64,8 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     doxygen
     pkg-config
-  ] ++ lib.optionals enableQt [ qt6.wrapQtAppsHook ];
+    qt6.wrapQtAppsHook
+  ];
 
   buildInputs =
     [
@@ -91,7 +90,12 @@ stdenv.mkDerivation (finalAttrs: {
       openssl
       pipewire
       portaudio
+      qt6.qtbase
+      qt6.qtmultimedia
+      qt6.qttools
+      qt6.qtwayland
       soundtouch
+      SDL2
       sndio
       spirv-tools
       vulkan-headers
@@ -99,17 +103,7 @@ stdenv.mkDerivation (finalAttrs: {
       xorg.libXext
       zstd
     ]
-    ++ optionals enableQt (
-      with qt6;
-      [
-        qtbase
-        qtmultimedia
-        qttools
-        qtwayland
-      ]
-    )
     ++ optionals enableQtTranslations [ qt6.qttools ]
-    ++ optionals enableSDL2 [ SDL2 ]
     ++ optionals enableCubeb [ cubeb ]
     ++ optionals useDiscordRichPresence [ rapidjson ];
 
@@ -147,10 +141,7 @@ stdenv.mkDerivation (finalAttrs: {
     (cmakeBool "DISABLE_SYSTEM_LODEPNG" true)
     (cmakeBool "DISABLE_SYSTEM_VMA" true)
     (cmakeBool "DISABLE_SYSTEM_XBYAK" true)
-    (cmakeBool "ENABLE_QT" enableQt)
     (cmakeBool "ENABLE_QT_TRANSLATION" enableQtTranslations)
-    (cmakeBool "ENABLE_SDL2" enableSDL2)
-    (cmakeBool "ENABLE_SDL2_FRONTEND" enableSDL2)
     (cmakeBool "ENABLE_CUBEB" enableCubeb)
     (cmakeBool "USE_DISCORD_PRESENCE" useDiscordRichPresence)
   ];
