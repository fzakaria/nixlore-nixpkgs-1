From: "Infinidoge" <infinidoge@inx.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cgoban: use jdk17 instead of adoptopenjdk-bin
Date: Fri, 10 May 2024 01:02:27 +0000
Message-ID: <310466.patch.0979f40aeb6d@nixpkgs.nixlore.dev>
In-Reply-To: <310466@nixpkgs.nixlore.dev>
References: <310466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310466/commits/0979f40aeb6da0a027ece586055c9b599cae5f96
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cgoban/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/cgoban/default.nix b/pkgs/games/cgoban/default.nix
index dbd14127ff67..5b453b728d4c 100644
--- a/pkgs/games/cgoban/default.nix
+++ b/pkgs/games/cgoban/default.nix
@@ -1,7 +1,7 @@
 { lib
 , stdenv
 , writers
-, adoptopenjdk-jre-bin
+, temurin-jre-bin-17
 , fetchurl
 , makeWrapper
 }:
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
   pname = "cgoban";
   version = "3.5.144";
 
-  nativeBuildInputs = [ adoptopenjdk-jre-bin makeWrapper ];
+  nativeBuildInputs = [ temurin-jre-bin-17 makeWrapper ];
 
   src = fetchurl {
     url = "https://web.archive.org/web/20240314222506/https://files.gokgs.com/javaBin/cgoban.jar";
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
     install -D $src $out/lib/cgoban.jar
-    makeWrapper ${adoptopenjdk-jre-bin}/bin/java $out/bin/cgoban --add-flags "-jar $out/lib/cgoban.jar"
+    makeWrapper ${temurin-jre-bin-17}/bin/java $out/bin/cgoban --add-flags "-jar $out/lib/cgoban.jar"
     runHook postInstall
   '';
 
@@ -35,6 +35,6 @@ stdenv.mkDerivation rec {
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.free;
     maintainers = with maintainers; [ savannidgerinel ];
-    platforms = adoptopenjdk-jre-bin.meta.platforms;
+    platforms = temurin-jre-bin-17.meta.platforms;
   };
 }
