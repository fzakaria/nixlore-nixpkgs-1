From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lime3ds: fix build
Date: Tue, 15 Oct 2024 23:48:09 +0000
Message-ID: <348927.patch.b4596b4773ef@nixpkgs.nixlore.dev>
In-Reply-To: <348927@nixpkgs.nixlore.dev>
References: <348927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348927/commits/b4596b4773ef53d77c4c4d4ab5816c7771530a0b
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lime3ds/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/lime3ds/package.nix b/pkgs/by-name/li/lime3ds/package.nix
index 717836fb1079..a9a0a4c9b794 100644
--- a/pkgs/by-name/li/lime3ds/package.nix
+++ b/pkgs/by-name/li/lime3ds/package.nix
@@ -7,9 +7,10 @@
   cpp-jwt,
   doxygen,
   enet,
+  fetchpatch,
   fetchzip,
   fmt,
-  ffmpeg-headless,
+  ffmpeg_6-headless,
   gamemode,
   httplib,
   inih,
@@ -77,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
       cpp-jwt
       enet
       fmt
-      ffmpeg-headless
+      ffmpeg_6-headless
       httplib
       inih
       libGL
@@ -112,6 +113,14 @@ stdenv.mkDerivation (finalAttrs: {
     ++ optionals enableCubeb [ cubeb ]
     ++ optional useDiscordRichPresence rapidjson;
 
+  patches = [
+    # FIXME: this patch fixes the build with newer QT versions, remove it when the new version gets released
+    (fetchpatch {
+      url = "https://patch-diff.githubusercontent.com/raw/Lime3DS/Lime3DS/pull/441.patch";
+      hash = "sha256-NKJ3fmh5kY/DaTCVbIz1dvJrvK5IbJt1eogrbXWciCI=";
+    })
+  ];
+
   postPatch = ''
     # Fix file not found when looking in var/empty instead of opt
     mkdir externals/dynarmic/src/dynarmic/ir/var
