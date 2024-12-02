From: "Marco Rebhan" <me@dblsaiko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] cplex: fix phase hooks
Date: Mon, 02 Dec 2024 14:19:28 +0000
Message-ID: <361105.patch.1f75f5cd8092@nixpkgs.nixlore.dev>
In-Reply-To: <361105@nixpkgs.nixlore.dev>
References: <361105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361105/commits/1f75f5cd8092b6dd7216be9dd5d2793e99e5d0b5
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/cplex/default.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/math/cplex/default.nix b/pkgs/applications/science/math/cplex/default.nix
index bdb8afb9dc02..9b0bbcfdd244 100644
--- a/pkgs/applications/science/math/cplex/default.nix
+++ b/pkgs/applications/science/math/cplex/default.nix
@@ -31,16 +31,22 @@ stdenv.mkDerivation rec {
 
   unpackPhase = "cp $src $name";
 
-  patchPhase = ''
+  postPatch = ''
     sed -i -e 's|/usr/bin/tr"|tr"         |' $name
   '';
 
   buildPhase = ''
+    runHook preBuild
+
      export JAVA_TOOL_OPTIONS=-Djdk.util.zip.disableZip64ExtraFieldValidation=true
      sh $name LAX_VM ${openjdk}/bin/java -i silent -DLICENSE_ACCEPTED=TRUE -DUSER_INSTALL_DIR=$out
+
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
     ln -s $out/opl/bin/x86-64_linux/oplrun\
       $out/opl/bin/x86-64_linux/oplrunjava\
@@ -48,12 +54,16 @@ stdenv.mkDerivation rec {
       $out/cplex/bin/x86-64_linux/cplex\
       $out/cpoptimizer/bin/x86-64_linux/cpoptimizer\
       $out/bin
+
+    runHook postInstall
   '';
 
   fixupPhase =
   let
     libraryPath = lib.makeLibraryPath [ stdenv.cc.cc gtk2 xorg.libXtst ];
   in ''
+    runHook preFixup
+
     interpreter=${stdenv.cc.libc}/lib/ld-linux-x86-64.so.2
 
     for pgm in $out/opl/bin/x86-64_linux/oplrun $out/opl/bin/x86-64_linux/oplrunjava $out/opl/oplide/oplide;
@@ -71,6 +81,8 @@ stdenv.mkDerivation rec {
         patchelf --set-interpreter "$interpreter" $pgm;
       fi
     done
+
+    runHook postFixup
   '';
 
   passthru = {
