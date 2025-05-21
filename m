From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picat: 3.6#8 -> 3.8#7
Date: Wed, 21 May 2025 19:06:03 +0000
Message-ID: <409519.patch.aca503c55dd5@nixpkgs.nixlore.dev>
In-Reply-To: <409519@nixpkgs.nixlore.dev>
References: <409519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409519/commits/aca503c55dd5f476e9bd674103b13084599d9cc9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picat/package.nix | 43 ++++++++++++++++++-------------
 1 file changed, 25 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/pi/picat/package.nix b/pkgs/by-name/pi/picat/package.nix
index 7aeeb75be2e7..839161187d46 100644
--- a/pkgs/by-name/pi/picat/package.nix
+++ b/pkgs/by-name/pi/picat/package.nix
@@ -5,49 +5,56 @@
   zlib,
 }:
 
-let
-  ARCH =
-    {
-      x86_64-linux = "linux64";
-      aarch64-linux = "linux64";
-      x86_64-cygwin = "cygwin64";
-      x86_64-darwin = "mac64";
-      aarch64-darwin = "mac64";
-    }
-    ."${stdenv.hostPlatform.system}" or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-in
 stdenv.mkDerivation {
   pname = "picat";
-  version = "3.6#8";
+  version = "3.8#7";
 
   src = fetchurl {
-    url = "http://picat-lang.org/download/picat368_src.tar.gz";
-    hash = "sha256-eJxF5atvJq3fhFltcQCGTP/sgUmfsfCohUgm3x2U1n0=";
+    url = "https://picat-lang.org/download/picat387_src.tar.gz";
+    hash = "sha256-H+aFmagdb7jU4LZCYrNPa4ZWVB1ziiJHrUe4b1ImWks=";
   };
 
   buildInputs = [ zlib ];
 
-  inherit ARCH;
+  env.ARCH =
+    {
+      x86_64-linux = "linux64";
+      aarch64-linux = "linux64";
+      x86_64-cygwin = "cygwin64";
+      x86_64-darwin = "mac64";
+      aarch64-darwin = "mac64";
+    }
+    ."${stdenv.hostPlatform.system}" or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
   hardeningDisable = [ "format" ];
+
   enableParallelBuilding = true;
 
   buildPhase = ''
+    runHook preBuild
+
     cd emu
     make -j $NIX_BUILD_CORES -f Makefile.$ARCH
+
+    runHook postBuild
   '';
+
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin $out/share
     cp picat $out/bin/
     cp -r ../doc $out/share/doc
     cp -r ../exs $out/share/examples
+
+    runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Logic-based programming language";
     mainProgram = "picat";
     homepage = "http://picat-lang.org/";
-    license = licenses.mpl20;
+    license = lib.licenses.mpl20;
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
@@ -55,7 +62,7 @@ stdenv.mkDerivation {
       "x86_64-darwin"
       "aarch64-darwin"
     ];
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       earldouglas
       thoughtpolice
     ];
