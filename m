From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] therion: 6.1.8 -> 6.3.3
Date: Mon, 03 Mar 2025 01:45:35 +0000
Message-ID: <386549.patch.58c1ae9dce1c@nixpkgs.nixlore.dev>
In-Reply-To: <386549@nixpkgs.nixlore.dev>
References: <386549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386549/commits/58c1ae9dce1cce1999217375b0a450bf0b2d924e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/therion/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/th/therion/package.nix b/pkgs/by-name/th/therion/package.nix
index 34a51314af28..ac2a0d722673 100644
--- a/pkgs/by-name/th/therion/package.nix
+++ b/pkgs/by-name/th/therion/package.nix
@@ -25,17 +25,18 @@
   sqlite,
   libtiff,
   curl,
+  catch2,
 }:
 
 stdenv.mkDerivation rec {
   pname = "therion";
-  version = "6.1.8";
+  version = "6.3.3";
 
   src = fetchFromGitHub {
     owner = "therion";
     repo = "therion";
-    rev = "v${version}";
-    hash = "sha256-bmp0IZ4uAqDpe2e8UeIDUdFaaocx4OBIYuhnaHirqGc=";
+    tag = "v${version}";
+    hash = "sha256-yxY4rYaDmDK0mJH60FS12ILjntsjxhFNeijTFrNKSzU=";
   };
 
   nativeBuildInputs = [
@@ -75,10 +76,12 @@ stdenv.mkDerivation rec {
     tcl
     tclPackages.tcllib
     tclPackages.bwidget
+    catch2
   ];
 
   fixupPhase = ''
     runHook preFixup
+
     wrapProgram $out/bin/therion \
       --prefix PATH : ${
         lib.makeBinPath [
@@ -88,14 +91,15 @@ stdenv.mkDerivation rec {
       }
     wrapProgram $out/bin/xtherion \
       --prefix PATH : ${lib.makeBinPath [ tk ]}
+
     runHook postFixup
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Therion – cave surveying software";
     homepage = "https://therion.speleo.sk/";
     changelog = "https://github.com/therion/therion/blob/${src.rev}/CHANGES";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ matthewcroughan ];
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ matthewcroughan ];
   };
 }
