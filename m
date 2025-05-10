From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nagelfar: 1.3.3 -> 1.3.5
Date: Sat, 10 May 2025 16:52:21 +0000
Message-ID: <405941.patch.224c1760b6ad@nixpkgs.nixlore.dev>
In-Reply-To: <405941@nixpkgs.nixlore.dev>
References: <405941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405941/commits/224c1760b6ad718fad6fbbec2ea92df1f017e39a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nagelfar/package.nix | 28 +++++++++++++++++-----------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/na/nagelfar/package.nix b/pkgs/by-name/na/nagelfar/package.nix
index d0e02c9ee3e1..b908f29a7d88 100644
--- a/pkgs/by-name/na/nagelfar/package.nix
+++ b/pkgs/by-name/na/nagelfar/package.nix
@@ -1,18 +1,20 @@
 {
   lib,
-  fetchzip,
+  fetchurl,
   tcl,
   tclPackages,
   tk,
 }:
 
-tcl.mkTclDerivation {
+tcl.mkTclDerivation rec {
   pname = "nagelfar";
-  version = "1.3.3";
+  version = "1.3.5";
 
-  src = fetchzip {
-    url = "https://sourceforge.net/projects/nagelfar/files/Rel_133/nagelfar133.tar.gz";
-    sha256 = "sha256-bdH53LSOKMwq53obVQitl7bpaSpwvMce8oJgg/GKrg0=";
+  src = fetchurl {
+    url = "https://sourceforge.net/projects/nagelfar/files/Rel_${
+      lib.replaceString "." "" version
+    }/nagelfar${lib.replaceString "." "" version}.tar.gz";
+    hash = "sha256-O6+SD7NLc+MgZxGDZdB02FkpjivON0itlFhiS+zoWyM=";
   };
 
   buildInputs = [
@@ -22,10 +24,14 @@ tcl.mkTclDerivation {
   ];
 
   installPhase = ''
-    install -Dm 755 $src/nagelfar.tcl $out/bin/nagelfar
+    runHook preInstall
+
+    install -Dm 755 nagelfar.tcl $out/bin/nagelfar
+
+    runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://nagelfar.sourceforge.net/";
     description = "Static syntax checker (linter) for Tcl";
     longDescription = ''
@@ -33,8 +39,8 @@ tcl.mkTclDerivation {
       and is very extendable through its syntax database and plugins.
     '';
     mainProgram = "nagelfar";
-    license = licenses.gpl3Plus;
-    platforms = platforms.all;
-    maintainers = [ maintainers.nat-418 ];
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.nat-418 ];
   };
 }
