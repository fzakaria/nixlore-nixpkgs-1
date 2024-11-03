From: "Tomo" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] rhino: format with nixfmt-rfc-style
Date: Sun, 03 Nov 2024 00:46:45 +0000
Message-ID: <353254.patch.3d2d26bca31b@nixpkgs.nixlore.dev>
In-Reply-To: <353254@nixpkgs.nixlore.dev>
References: <353254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353254/commits/3d2d26bca31bed051cbaaf5d5eedd592656638aa
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/java/rhino/default.nix          | 55 ++++++++++++-------
 1 file changed, 34 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/libraries/java/rhino/default.nix b/pkgs/development/libraries/java/rhino/default.nix
index 7d51386c589c..0945da7fc168 100644
--- a/pkgs/development/libraries/java/rhino/default.nix
+++ b/pkgs/development/libraries/java/rhino/default.nix
@@ -1,7 +1,15 @@
-{ fetchurl, lib, stdenv, unzip, ant, javac, jvm }:
+{
+  fetchurl,
+  lib,
+  stdenv,
+  unzip,
+  ant,
+  javac,
+  jvm,
+}:
 
 let
-  xbeans  = fetchurl {
+  xbeans = fetchurl {
     url = "http://archive.apache.org/dist/xmlbeans/binaries/xmlbeans-2.2.0.zip";
     sha256 = "1pb08d9j81d0wz5wj31idz198iwhqb7mch872n08jh1354rjlqwk";
   };
@@ -17,42 +25,47 @@ stdenv.mkDerivation rec {
 
   patches = [ ./gcj-type-mismatch.patch ];
 
-  hardeningDisable = [ "fortify" "format" ];
+  hardeningDisable = [
+    "fortify"
+    "format"
+  ];
 
-  preConfigure =
-    ''
-      find -name \*.jar -or -name \*.class -exec rm -v {} \;
+  preConfigure = ''
+    find -name \*.jar -or -name \*.class -exec rm -v {} \;
 
-      # The build process tries to download it by itself.
-      mkdir -p "build/tmp-xbean"
-      ln -sv "${xbeans}" "build/tmp-xbean/xbean.zip"
-    '';
+    # The build process tries to download it by itself.
+    mkdir -p "build/tmp-xbean"
+    ln -sv "${xbeans}" "build/tmp-xbean/xbean.zip"
+  '';
 
   nativeBuildInputs = [ unzip ];
-  buildInputs = [ ant javac jvm ];
+  buildInputs = [
+    ant
+    javac
+    jvm
+  ];
 
   buildPhase = "ant jar";
-  doCheck    = false;
+  doCheck = false;
 
   # FIXME: Install javadoc as well.
-  installPhase =
-    ''
-      mkdir -p "$out/share/java"
-      cp -v *.jar "$out/share/java"
-    '';
+  installPhase = ''
+    mkdir -p "$out/share/java"
+    cp -v *.jar "$out/share/java"
+  '';
 
   meta = with lib; {
     description = "Implementation of JavaScript written in Java";
-
     longDescription = ''
       Rhino is an open-source implementation of JavaScript written
       entirely in Java.  It is typically embedded into Java applications
       to provide scripting to end users.
     '';
-
     homepage = "http://www.mozilla.org/rhino/";
-
-    license = with licenses; [ mpl11 /* or */ gpl2Plus ];
+    license = with licenses; [
+      mpl11 # or
+      gpl2Plus
+    ];
     platforms = platforms.linux ++ platforms.darwin;
   };
 }
