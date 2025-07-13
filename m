From: "Paul-Henri Froidmont" <git.contact-57n2p@froidmont.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mill: 0.12.14 -> 1.0.0
Date: Sun, 13 Jul 2025 22:05:46 +0000
Message-ID: <424932.patch.47c98b95e8ec@nixpkgs.nixlore.dev>
In-Reply-To: <424932@nixpkgs.nixlore.dev>
References: <424932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424932/commits/47c98b95e8ec74dd785a015505afb48fc1373a53
X-GitHub-Login: phfroidmont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mill/package.nix | 21 +++------------------
 1 file changed, 3 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/mi/mill/package.nix b/pkgs/by-name/mi/mill/package.nix
index 4968f0cffd84..7b2b61137001 100644
--- a/pkgs/by-name/mi/mill/package.nix
+++ b/pkgs/by-name/mi/mill/package.nix
@@ -2,21 +2,17 @@
   lib,
   stdenv,
   fetchurl,
-  jre,
-  makeWrapper,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mill";
-  version = "0.12.14";
+  version = "1.0.0";
 
   src = fetchurl {
     url = "https://repo1.maven.org/maven2/com/lihaoyi/mill-dist/${finalAttrs.version}/mill-dist-${finalAttrs.version}.exe";
-    hash = "sha256-2MyufFcgKH/bxVB83qXNESByAdgbzhyIHqAr36Bb9o0=";
+    hash = "sha256-pgkwME2xs4ezfWS1HGFS2uPIqqvECTOAILWmCqci2Aw=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
-
   dontUnpack = true;
   dontConfigure = true;
   dontBuild = true;
@@ -26,21 +22,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = ''
     runHook preInstall
-    install -Dm555 "$src" "$out/bin/.mill-wrapped"
-    # can't use wrapProgram because it sets --argv0
-    makeWrapper "$out/bin/.mill-wrapped" "$out/bin/mill" \
-      --prefix PATH : "${jre}/bin" \
-      --set JAVA_HOME "${jre}"
+    install -Dm555 "$src" "$out/bin/mill"
     runHook postInstall
   '';
 
-  doInstallCheck = true;
-  # The default release is a script which will do an impure download
-  # just ensure that the application can run without network
-  installCheckPhase = ''
-    $out/bin/mill --help > /dev/null
-  '';
-
   meta = with lib; {
     homepage = "https://com-lihaoyi.github.io/mill/";
     license = licenses.mit;
