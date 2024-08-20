From: "cjshearer" <cjshearer@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] pixelflasher: patchShebang instead of running with sh
Date: Tue, 20 Aug 2024 23:06:39 +0000
Message-ID: <336191.patch.41dbae74e0b1@nixpkgs.nixlore.dev>
In-Reply-To: <336191@nixpkgs.nixlore.dev>
References: <336191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336191/commits/41dbae74e0b161df160f0df088ca9c3bac33759b
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixelflasher/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pixelflasher/package.nix b/pkgs/by-name/pi/pixelflasher/package.nix
index decd0a0e3340..0050e02779b3 100644
--- a/pkgs/by-name/pi/pixelflasher/package.nix
+++ b/pkgs/by-name/pi/pixelflasher/package.nix
@@ -50,14 +50,18 @@ stdenv.mkDerivation (finalAttrs: {
     wxpython
   ];
 
-  patchPhase = ''
+  postPatch = ''
     # we set the default android-tools path for convenience
     substituteInPlace config.py --replace-fail \
       "platform_tools_path = None" "platform_tools_path = '/run/current-system/sw/bin/'"
+    patchShebangs .
   '';
 
   buildPhase = ''
-    sh build.sh
+    runHook preBuild
+    chmod +x build.sh
+    ./build.sh
+    runHook postBuild
   '';
 
   installPhase = ''
