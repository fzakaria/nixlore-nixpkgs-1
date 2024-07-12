From: "someplaceguy" <someplaceguy@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hol: kananaskis-14 -> trindemossen-1
Date: Fri, 12 Jul 2024 01:25:25 +0000
Message-ID: <326420.patch.3b83ccbce615@nixpkgs.nixlore.dev>
In-Reply-To: <326420@nixpkgs.nixlore.dev>
References: <326420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326420/commits/3b83ccbce6157e39b6757dfadbbec29eb37c6a56
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/hol/default.nix             | 55 ++++++++++---------
 1 file changed, 29 insertions(+), 26 deletions(-)

diff --git a/pkgs/applications/science/logic/hol/default.nix b/pkgs/applications/science/logic/hol/default.nix
index de47df098da1..3bca7da356c3 100644
--- a/pkgs/applications/science/logic/hol/default.nix
+++ b/pkgs/applications/science/logic/hol/default.nix
@@ -1,16 +1,26 @@
-{lib, stdenv, pkgs, fetchurl, graphviz, fontconfig, liberation_ttf,
+{lib, stdenv, pkgs, fetchurl, graphviz, fontconfig, liberation_ttf, mlton,
  experimentalKernel ? true}:
 
 let
   pname = "hol4";
-  vnum = "14";
+  vnum = "1";
 in
 
 let
-  version = "k.${vnum}";
-  longVersion = "kananaskis-${vnum}";
+  version = "t.${vnum}";
+  longVersion = "trindemossen-${vnum}";
   holsubdir = "hol-${longVersion}";
   kernelFlag = if experimentalKernel then "--expk" else "--stdknl";
+  buildSys = stdenv.buildPlatform.system;
+  hostSys = stdenv.hostPlatform.system;
+  # the current version of mlton doesn't support i686-linux
+  # it also fails to build with musl
+  useMlton = buildSys != "i686-linux" && hostSys != "i686-linux"
+    && !stdenv.buildPlatform.isMusl
+    && !stdenv.hostPlatform.isMusl
+    && lib.elem buildSys mlton.meta.platforms
+    && lib.elem hostSys mlton.meta.platforms;
+
 in
 
 let
@@ -24,13 +34,16 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "mirror://sourceforge/hol/hol/${longVersion}/${holsubdir}.tar.gz";
-    sha256 = "6Mc/qsEjzxGqzt6yP6x/1Tmqpwc1UDGlwV1Gl+4pMsY=";
+    hash = "sha256-0y7Gduv4eX0Bc6a1xY3aKjiAQbnzwpKSwsnL7IdFuXQ=";
   };
 
-  buildInputs = [polymlEnableShared graphviz fontconfig liberation_ttf];
+  buildInputs = [
+    polymlEnableShared graphviz fontconfig liberation_ttf
+  ] ++ lib.optional useMlton mlton;
 
-  buildCommand = ''
+  enableParallelBuilding = true;
 
+  buildPhase = ''
     mkdir chroot-fontconfig
     cat ${fontconfig.out}/etc/fonts/fonts.conf > chroot-fontconfig/fonts.conf
     sed -e 's@</fontconfig>@@' -i chroot-fontconfig/fonts.conf
@@ -40,33 +53,23 @@ stdenv.mkDerivation {
     export FONTCONFIG_FILE=$(pwd)/chroot-fontconfig/fonts.conf
 
     mkdir -p "$out/src"
-    cd  "$out/src"
-
-    tar -xzf "$src"
-    cd ${holsubdir}
-
-    substituteInPlace tools/Holmake/Holmake_types.sml \
-      --replace "\"/bin/" "\"" \
-
 
-    for f in tools/buildutils.sml help/src-sml/DOT;
-    do
-      substituteInPlace $f --replace "\"/usr/bin/dot\"" "\"${graphviz}/bin/dot\""
-    done
-
-    #sed -ie "/compute/,999 d" tools/build-sequence # for testing
+    cp -a . "$out/src"
+    cd "$out/src"
 
     poly < tools/smart-configure.sml
 
-    bin/build ${kernelFlag}
+    jobs=''${enableParallelBuilding:+$NIX_BUILD_CORES}
+
+    bin/build ${kernelFlag} -j ''${jobs:-1}
+  '';
 
+  installPhase = ''
     mkdir -p "$out/bin"
-    ln -st $out/bin  $out/src/${holsubdir}/bin/*
-    # ln -s $out/src/hol4.${version}/bin $out/bin
+    ln -st "$out/bin" "$out"/src/bin/*
   '';
 
   meta = with lib; {
-    broken = (stdenv.isLinux && stdenv.isAarch64);
     description = "Interactive theorem prover based on Higher-Order Logic";
     longDescription = ''
       HOL4 is the latest version of the HOL interactive proof
@@ -80,7 +83,7 @@ stdenv.mkDerivation {
       implementing combinations of deduction, execution and property
       checking.
     '';
-    homepage = "http://hol.sourceforge.net/";
+    homepage = "https://hol-theorem-prover.org/";
     license = licenses.bsd3;
     platforms = platforms.unix;
     maintainers = with maintainers; [ mudri ];
