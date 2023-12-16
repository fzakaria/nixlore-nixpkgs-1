From: "revol-xut" <revol-xut@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lingua-franca: 0.4.0 -> 0.5.1
Date: Sat, 16 Dec 2023 02:23:15 +0000
Message-ID: <274592.patch.27ec16d65cb4@nixpkgs.nixlore.dev>
In-Reply-To: <274592@nixpkgs.nixlore.dev>
References: <274592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274592/commits/27ec16d65cb4938726bf8f6249630a358dfd497a
X-GitHub-Login: tanneberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/lingua-franca/default.nix        | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/compilers/lingua-franca/default.nix b/pkgs/development/compilers/lingua-franca/default.nix
index fccfa1eb691b..1551d9222bb2 100644
--- a/pkgs/development/compilers/lingua-franca/default.nix
+++ b/pkgs/development/compilers/lingua-franca/default.nix
@@ -1,24 +1,18 @@
-{ lib, pkgs, stdenv, fetchzip, jdk17_headless }:
+{ lib, pkgs, stdenv, jdk17_headless }:
 
 stdenv.mkDerivation rec {
   pname = "lfc";
-  version = "0.4.0";
+  version = "0.5.1";
 
-  src = fetchzip {
-    url = "https://github.com/lf-lang/lingua-franca/releases/download/v${version}/lf-cli-${version}.zip";
-    sha256 = "sha256-LrAm77iPUlqVfRdYy2bZ4mim7DHIr5JxPdbrgxokGvc=";
+  src = builtins.fetchTarball {
+    url = "https://github.com/lf-lang/lingua-franca/releases/download/v${version}/lf-cli-${version}-Linux-x86_64.tar.gz";
+    sha256 = "110kph2di59wj32gx4ymh4237dvyd9m2daamnyxck89vw7la9sjp";
   };
 
   buildInputs = [ jdk17_headless ];
 
   _JAVA_HOME = "${jdk17_headless}/";
 
-  postPatch = ''
-    substituteInPlace bin/lfc \
-      --replace 'base=`dirname $(dirname ''${abs_path})`' "base='$out'" \
-      --replace "run_lfc_with_args" "${jdk17_headless}/bin/java -jar $out/lib/jars/org.lflang.lfc-${version}-all.jar"
-  '';
-
   installPhase = ''
     cp -r ./ $out/
     chmod +x $out/bin/lfc
@@ -31,7 +25,7 @@ stdenv.mkDerivation rec {
       and possibly time-sensitive applications ranging from low-level
       embedded code to distributed cloud and edge applications.
     '';
-    homepage = "https://github.com/lf-lang/lingua-franca";
+    homepage = "https://lf-lang.org";
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.bsd2;
     platforms = platforms.linux;
