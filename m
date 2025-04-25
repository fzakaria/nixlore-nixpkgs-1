From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] titanion: fix build and cleanup
Date: Fri, 25 Apr 2025 17:01:30 +0000
Message-ID: <401812.patch.e587e2d66016@nixpkgs.nixlore.dev>
In-Reply-To: <401812@nixpkgs.nixlore.dev>
References: <401812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401812/commits/e587e2d6601654b5287aa2583fb4a0845a9ea9ad
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/titanion/package.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ti/titanion/package.nix b/pkgs/by-name/ti/titanion/package.nix
index 2235d32c5148..93a7a9269a1f 100644
--- a/pkgs/by-name/ti/titanion/package.nix
+++ b/pkgs/by-name/ti/titanion/package.nix
@@ -5,6 +5,8 @@
   fetchurl,
   unzip,
   gdc,
+  libGL,
+  libGLU,
   SDL,
   SDL_mixer,
   bulletml,
@@ -16,7 +18,7 @@ let
     fetchpatch {
       name = "${patchname}.patch";
       url = "https://sources.debian.org/data/main/t/titanion/0.3.dfsg1-7/debian/patches/${patchname}";
-      sha256 = hash;
+      inherit hash;
     };
 
 in
@@ -28,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     url = "http://abagames.sakura.ne.jp/windows/ttn${
       lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version
     }.zip";
-    sha256 = "sha256-fR0cufi6dU898wP8KGl/vxbfQJzMmMxlYZ3QNGLajfM=";
+    hash = "sha256-fR0cufi6dU898wP8KGl/vxbfQJzMmMxlYZ3QNGLajfM=";
   };
 
   patches = [
@@ -58,23 +60,27 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    libGL
+    libGLU
     SDL
     SDL_mixer
     bulletml
   ];
 
   installPhase = ''
+    runHook preInstall
     install -Dm755 titanion $out/bin/titanion
     mkdir -p $out/share/games/titanion
     cp -r sounds images $out/share/games/titanion/
+    runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "http://www.asahi-net.or.jp/~cs8k-cyu/windows/ttn_e.html";
     description = "Strike down super high-velocity swooping insects";
     mainProgram = "titanion";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ fgaz ];
-    platforms = platforms.all;
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ fgaz ];
+    platforms = lib.platforms.all;
   };
 })
