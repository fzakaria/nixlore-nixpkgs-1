From: "Deadbeef" <ent3rm4n@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stegsolve: 1.3 -> 1.3.1
Date: Wed, 26 Feb 2025 11:08:55 +0000
Message-ID: <385223.patch.e12ca1b0a8be@nixpkgs.nixlore.dev>
In-Reply-To: <385223@nixpkgs.nixlore.dev>
References: <385223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385223/commits/e12ca1b0a8bee4109192eff58dc50c33fb958e08
X-GitHub-Login: fee1-dead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package now builds from source with license changed to the MIT
license. I have obtained permission from the original author of
stegsolve, see the new repository for more info. Also add myself to the
maintainers list.
---
 pkgs/by-name/st/stegsolve/package.nix | 75 +++++++++++++++------------
 1 file changed, 41 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/st/stegsolve/package.nix b/pkgs/by-name/st/stegsolve/package.nix
index bd03768e4dea..0124cefd0dc6 100644
--- a/pkgs/by-name/st/stegsolve/package.nix
+++ b/pkgs/by-name/st/stegsolve/package.nix
@@ -1,63 +1,70 @@
 {
   lib,
-  stdenvNoCC,
-  fetchurl,
-  jre,
+  stdenv,
+  fetchFromGitHub,
+  jdk,
   makeWrapper,
   copyDesktopItems,
   makeDesktopItem,
 }:
 
-stdenvNoCC.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "stegsolve";
-  version = "1.3";
+  version = "1.3.1";
 
-  src = fetchurl {
-    # No versioned binary is published :(
-    url = "https://web.archive.org/web/20230319054116if_/http://www.caesum.com/handbook/Stegsolve.jar";
-    sha256 = "0np5zb28sg6yzkp1vic80pm8iiaamvjpbf5dxmi9kwvqcrh4jyq0";
+  src = fetchFromGitHub {
+    owner = "fee1-dead";
+    repo = "Stegsolve";
+    rev = finalAttrs.version;
+    hash = "sha256-WiIZymeYnub0JilWGLXKhQKEoO1hce5DarbEjp+rTGQ==";
   };
 
-  dontUnpack = true;
-
-  desktopItems = [
-    (makeDesktopItem {
-      type = "Application";
-      name = "stegsolve";
-      desktopName = "Stegsolve";
-      comment = "A steganographic image analyzer, solver and data extractor for challanges";
-      exec = "stegsolve";
-      categories = [ "Graphics" ];
-    })
-  ];
-
   nativeBuildInputs = [
     makeWrapper
     copyDesktopItems
   ];
+  buildInputs = [ jdk ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir -p out/
+    javac -d out/ -sourcepath src/ -classpath out/ -encoding utf8 src/**/*.java
+
+    runHook postBuild
+  '';
 
   installPhase = ''
     runHook preInstall
 
-    export JAR=$out/share/java/stegsolve/stegsolve.jar
-    install -D $src $JAR
-    makeWrapper ${jre}/bin/java $out/bin/stegsolve \
-      --add-flags "-jar $JAR"
+    mkdir -p $out/lib/
+    mv out $out/lib/stegsolve
+
+    makeWrapper ${jdk}/bin/java $out/bin/stegsolve \
+      --add-flags "-classpath $out/lib/stegsolve stegsolve.StegSolve"
 
     runHook postInstall
   '';
 
+  desktopItems = [
+    (makeDesktopItem {
+      type = "Application";
+      name = "stegsolve";
+      desktopName = "Stegsolve";
+      comment = "A steganographic image analyzer, solver and data extractor for challanges";
+      exec = "stegsolve";
+      categories = [ "Graphics" ];
+    })
+  ];
+
   meta = {
     description = "Steganographic image analyzer, solver and data extractor for challanges";
     homepage = "https://www.wechall.net/forum/show/thread/527/Stegsolve_1.3/";
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    license = {
-      fullName = "Cronos License";
-      url = "http://www.caesum.com/legal.php";
-      free = false;
-      redistributable = true;
-    };
-    maintainers = with lib.maintainers; [ emilytrau ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      emilytrau
+      fee1-dead
+    ];
     platforms = lib.platforms.all;
     mainProgram = "stegsolve";
   };
