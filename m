From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alda: run hooks in installPhase, set meta values for sub-packages
Date: Mon, 12 May 2025 19:25:12 +0000
Message-ID: <406542.patch.932a11366a1a@nixpkgs.nixlore.dev>
In-Reply-To: <406542@nixpkgs.nixlore.dev>
References: <406542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406542/commits/932a11366a1a5dcd05bc2c2eef3ed831b2b4c577
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alda/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alda/package.nix b/pkgs/by-name/al/alda/package.nix
index 6ffb62d1c102..d62989bb243e 100644
--- a/pkgs/by-name/al/alda/package.nix
+++ b/pkgs/by-name/al/alda/package.nix
@@ -14,7 +14,7 @@ let
   src = fetchFromGitHub {
     owner = "alda-lang";
     repo = "alda";
-    rev = "release-${version}";
+    tag = "release-${version}";
     hash = "sha256-//VfegK8wkGKSpvtsNTEQqbVJkcucNiamoNIXaEBLb8=";
   };
   license = lib.licenses.epl20;
@@ -46,6 +46,8 @@ let
       inherit license;
       homepage = "https://github.com/alda-lang/alda/tree/master/client";
       broken = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+      maintainers = [ lib.maintainers.ericdallo ];
+      platforms = lib.platforms.unix;
     };
   };
   alda_player = stdenv.mkDerivation {
@@ -67,16 +69,22 @@ let
     gradleBuildTask = "fatJar";
 
     installPhase = ''
+      runHook preInstall
+
       mkdir -p $out/{bin,share}
       cp build/libs/alda-player-fat.jar $out/share
 
       makeWrapper ${lib.getExe jre} $out/bin/alda-player \
         --add-flags "-jar $out/share/alda-player-fat.jar"
+
+      runHook postInstall
     '';
 
     meta = {
       inherit license;
       homepage = "https://github.com/alda-lang/alda/tree/master/player";
+      maintainers = [ lib.maintainers.ericdallo ];
+      platforms = lib.platforms.unix;
     };
   };
 in
@@ -96,6 +104,6 @@ symlinkJoin {
       binaryBytecode
     ];
     maintainers = [ lib.maintainers.ericdallo ];
-    platforms = jre.meta.platforms;
+    platforms = lib.platforms.unix;
   };
 }
