From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] treewide: refactor to use darwin.installBinaryPackage (iina)
Date: Thu, 07 Mar 2024 05:14:49 +0000
Message-ID: <293961.patch.2f0724c64f22@nixpkgs.nixlore.dev>
In-Reply-To: <293961@nixpkgs.nixlore.dev>
References: <293961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293961/commits/2f0724c64f22ef7d1374e319954f2dbb92912ecf
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ii/iina/package.nix | 22 +++++++++-------------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ii/iina/package.nix b/pkgs/by-name/ii/iina/package.nix
index 2288a688cf0d..4d7e418f0a6d 100644
--- a/pkgs/by-name/ii/iina/package.nix
+++ b/pkgs/by-name/ii/iina/package.nix
@@ -1,11 +1,11 @@
 { lib
 , fetchurl
-, stdenv
-, undmg
+, stdenvNoCC
+, darwin
 , nix-update-script
 }:
 
-stdenv.mkDerivation rec {
+darwin.installBinaryPackage rec {
   pname = "iina";
   version = "1.3.4";
 
@@ -14,14 +14,12 @@ stdenv.mkDerivation rec {
     hash = "sha256-feUPWtSi/Vsnv1mjGyBgB0wFMxx6r6UzrUratlAo14w=";
   };
 
-  nativeBuildInputs = [ undmg ];
+  appName = "IINA.app";
+  sourceRoot = "IINA";
 
-  sourceRoot = "IINA.app";
-
-  installPhase = ''
-    mkdir -p $out/{bin,Applications/IINA.app}
-    cp -R . "$out/Applications/IINA.app"
-    ln -s "$out/Applications/IINA.app/Contents/MacOS/iina-cli" "$out/bin/iina"
+  postInstall = ''
+    mkdir -p $out/bin
+    ln -s $out/Applications/IINA.app/Contents/MacOS/${meta.mainProgram} $out/bin/${meta.mainProgram}
   '';
 
   passthru.updateScript = nix-update-script { };
@@ -29,10 +27,8 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "https://iina.io/";
     description = "The modern media player for macOS";
-    platforms = platforms.darwin;
     license = licenses.gpl3;
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    mainProgram = "iina";
+    mainProgram = "iina-cli";
     maintainers = with maintainers; [ arkivm stepbrobd ];
   };
 }
