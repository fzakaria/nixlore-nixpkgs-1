From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lime3ds: 2118.2 -> 2119
Date: Wed, 30 Oct 2024 23:09:22 +0000
Message-ID: <352487.patch.f5fc59f9954f@nixpkgs.nixlore.dev>
In-Reply-To: <352487@nixpkgs.nixlore.dev>
References: <352487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352487/commits/f5fc59f9954f32a1330e0422e1e4cb489190f14b
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lime3ds/package.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/li/lime3ds/package.nix b/pkgs/by-name/li/lime3ds/package.nix
index a9a0a4c9b794..148ddc8ab65d 100644
--- a/pkgs/by-name/li/lime3ds/package.nix
+++ b/pkgs/by-name/li/lime3ds/package.nix
@@ -7,7 +7,6 @@
   cpp-jwt,
   doxygen,
   enet,
-  fetchpatch,
   fetchzip,
   fmt,
   ffmpeg_6-headless,
@@ -56,11 +55,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "lime3ds";
-  version = "2118.2";
+  version = "2119";
 
   src = fetchzip {
     url = "https://github.com/Lime3DS/Lime3DS/releases/download/${finalAttrs.version}/lime3ds-unified-source-${finalAttrs.version}.tar.xz";
-    hash = "sha256-DovVkk5QolOizV3mfxtMNMeIJWYs3xAu96icrTcQN68=";
+    hash = "sha256-cBPSzkvvivWGTD2E7fjeY3uJ1nSlALbOgIalGdk6xLU=";
   };
 
   nativeBuildInputs = [
@@ -91,7 +90,6 @@ stdenv.mkDerivation (finalAttrs: {
       openssl
       pipewire
       portaudio
-      SDL2
       soundtouch
       sndio
       spirv-tools
@@ -109,18 +107,11 @@ stdenv.mkDerivation (finalAttrs: {
         qtwayland
       ]
     )
+    ++ optionals enableSdl2Frontend [ SDL2 ]
     ++ optionals enableQtTranslations [ kdePackages.qttools ]
     ++ optionals enableCubeb [ cubeb ]
     ++ optional useDiscordRichPresence rapidjson;
 
-  patches = [
-    # FIXME: this patch fixes the build with newer QT versions, remove it when the new version gets released
-    (fetchpatch {
-      url = "https://patch-diff.githubusercontent.com/raw/Lime3DS/Lime3DS/pull/441.patch";
-      hash = "sha256-NKJ3fmh5kY/DaTCVbIz1dvJrvK5IbJt1eogrbXWciCI=";
-    })
-  ];
-
   postPatch = ''
     # Fix file not found when looking in var/empty instead of opt
     mkdir externals/dynarmic/src/dynarmic/ir/var
