From: "Coutinho de Souza" <dev@onemoresuza.mailer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] haredo: make use of buildHarePackage
Date: Mon, 11 Mar 2024 01:05:01 +0000
Message-ID: <294881.patch.d3014c6fdc47@nixpkgs.nixlore.dev>
In-Reply-To: <294881@nixpkgs.nixlore.dev>
References: <294881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294881/commits/d3014c6fdc470e2ef1ebac8ca3300411c9e7dd64
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/haredo/package.nix | 24 +++++++++---------------
 1 file changed, 9 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ha/haredo/package.nix b/pkgs/by-name/ha/haredo/package.nix
index e31ae96c7832..653a4b61a429 100644
--- a/pkgs/by-name/ha/haredo/package.nix
+++ b/pkgs/by-name/ha/haredo/package.nix
@@ -1,13 +1,13 @@
-{ stdenv
-, lib
+{ lib
 , fetchFromSourcehut
-, hare
+, stdenv
 , scdoc
 , nix-update-script
 , makeWrapper
 , bash
+, buildHarePackage
 }:
-stdenv.mkDerivation (finalAttrs: {
+buildHarePackage (finalAttrs: {
   pname = "haredo";
   version = "1.0.5";
 
@@ -21,27 +21,21 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    hare
     makeWrapper
     scdoc
   ];
 
   enableParallelChecking = true;
 
-  doCheck = true;
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
   dontConfigure = true;
 
-  preBuild = ''
-    HARECACHE="$(mktemp -d --tmpdir harecache.XXXXXXXX)"
-    export HARECACHE
-    export PREFIX=${builtins.placeholder "out"}
-  '';
-
   buildPhase = ''
     runHook preBuild
 
-    ./bootstrap.sh
+    hare build -o ./bin/haredo $HAREFLAGS src
+    scdoc <./doc/haredo.1.scd >./doc/haredo.1
 
     runHook postBuild
   '';
@@ -57,7 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    ./bootstrap.sh install
+    install -Dm0755 ./bin/haredo $out/bin/haredo
+    install -Dm0644 ./doc/haredo.1 $out/share/man/man1/haredo.1
 
     runHook postInstall
   '';
@@ -77,6 +72,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.wtfpl;
     maintainers = with lib.maintainers; [ onemoresuza ];
     mainProgram = "haredo";
-    inherit (hare.meta) platforms badPlatforms;
   };
 })
