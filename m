From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mprime: 30.8b15 -> 30.19b21
Date: Mon, 21 Apr 2025 20:31:38 +0000
Message-ID: <400625.patch.1a118d767a65@nixpkgs.nixlore.dev>
In-Reply-To: <400625@nixpkgs.nixlore.dev>
References: <400625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400625/commits/1a118d767a6506b74cf0555cd03cf90180113174
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mprime/package.nix | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/mp/mprime/package.nix b/pkgs/by-name/mp/mprime/package.nix
index 8cdf5f1b1479..4dc51ba2a9ea 100644
--- a/pkgs/by-name/mp/mprime/package.nix
+++ b/pkgs/by-name/mp/mprime/package.nix
@@ -29,23 +29,21 @@ let
     ."${stdenv.hostPlatform.system}" or throwSystem;
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "mprime";
-  version = "30.8b15";
+  version = "30.19b21";
 
   src = fetchurl {
-    url = "https://www.mersenne.org/ftp_root/gimps/p95v${
-      lib.replaceStrings [ "." ] [ "" ] version
-    }.source.zip";
-    hash = "sha256-CNYorZStHV0aESGX9LfLZ4oD5PFR2UOFLN1MiLaKw58=";
+    url = "https://www.mersenne.org/download/software/v30/30.19/p95v3019b21.source.zip";
+    hash = "sha256-vchDpUem+R3GcASj77zZmFivfbB17Nd7cYiyPlrCzio=";
   };
 
   postPatch = ''
     sed -i ${srcDir}/makefile \
       -e 's/^LFLAGS =.*//'
     substituteInPlace ${srcDir}/makefile \
-      --replace '-Wl,-Bstatic'  "" \
-      --replace '-Wl,-Bdynamic' ""
+      --replace-fail '-Wl,-Bstatic'  "" \
+      --replace-fail '-Wl,-Bdynamic' ""
   '';
 
   sourceRoot = ".";
@@ -70,7 +68,7 @@ stdenv.mkDerivation rec {
     install -Dm555 -t $out/bin ${srcDir}/mprime
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Mersenne prime search / System stability tester";
     longDescription = ''
       MPrime is the Linux command-line interface version of Prime95, to be run
@@ -81,7 +79,7 @@ stdenv.mkDerivation rec {
     homepage = "https://www.mersenne.org/";
     # Unfree, because of a license requirement to share prize money if you find
     # a suitable prime. http://www.mersenne.org/legal/#EULA
-    license = licenses.unfree;
+    license = lib.licenses.unfree;
     # Untested on linux-32 and osx. Works in theory.
     platforms = [
       "i686-linux"
