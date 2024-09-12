From: "Enric Morales" <me@enric.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] gnucobol: nixfmt
Date: Thu, 12 Sep 2024 05:21:12 +0000
Message-ID: <341303.patch.16686f2b3f11@nixpkgs.nixlore.dev>
In-Reply-To: <341303@nixpkgs.nixlore.dev>
References: <341303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341303/commits/16686f2b3f11bb6a93310aeea723f167dc05f736
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnucobol/package.nix | 81 +++++++++++++++++-----------
 1 file changed, 50 insertions(+), 31 deletions(-)

diff --git a/pkgs/by-name/gn/gnucobol/package.nix b/pkgs/by-name/gn/gnucobol/package.nix
index e42840bcb163..f68390c2879a 100644
--- a/pkgs/by-name/gn/gnucobol/package.nix
+++ b/pkgs/by-name/gn/gnucobol/package.nix
@@ -1,20 +1,21 @@
-{ lib
-, stdenv
-, fetchurl
-, autoconf269
-, automake
-, libtool
-, pkg-config
-# libs
-, cjson
-, db
-, gmp
-, libxml2
-, ncurses
-# docs
-, help2man
-, texinfo
-, texliveBasic
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoconf269,
+  automake,
+  libtool,
+  pkg-config,
+  # libs
+  cjson,
+  db,
+  gmp,
+  libxml2,
+  ncurses,
+  # docs
+  help2man,
+  texinfo,
+  texliveBasic,
 # test
 }:
 
@@ -45,9 +46,14 @@ stdenv.mkDerivation rec {
     ncurses
   ];
 
-  outputs = [ "bin" "dev" "lib" "out" ];
+  outputs = [
+    "bin"
+    "dev"
+    "lib"
+    "out"
+  ];
   # XXX: Without this, we get a cycle between bin and dev
-  propagatedBuildOutputs = [];
+  propagatedBuildOutputs = [ ];
 
   # Skips a broken test
   postPatch = ''
@@ -59,15 +65,17 @@ stdenv.mkDerivation rec {
     sed -i '2894s/^/AT_SKIP_IF([true])/' tests/testsuite.src/run_file.at
   '';
 
-  preConfigure = ''
-    autoconf
-    aclocal
-    automake
-  '' + lib.optionalString stdenv.isDarwin ''
-    # when building with nix on darwin, configure will use GNU strip,
-    # which fails due to using --strip-unneeded, which is not supported
-    substituteInPlace configure --replace-fail '"GNU strip"' 'FAKE GNU strip'
-  '';
+  preConfigure =
+    ''
+      autoconf
+      aclocal
+      automake
+    ''
+    + lib.optionalString stdenv.isDarwin ''
+      # when building with nix on darwin, configure will use GNU strip,
+      # which fails due to using --strip-unneeded, which is not supported
+      substituteInPlace configure --replace-fail '"GNU strip"' 'FAKE GNU strip'
+    '';
 
   # error: call to undeclared function 'xmlCleanupParser'
   # ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
@@ -75,7 +83,11 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  installFlags = [ "install-pdf" "install-html" "localedir=$out/share/locale" ];
+  installFlags = [
+    "install-pdf"
+    "install-html"
+    "localedir=$out/share/locale"
+  ];
 
   # Tests must run after install.
   doCheck = false;
@@ -109,8 +121,15 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Free/libre COBOL compiler";
     homepage = "https://gnu.org/software/gnucobol/";
-    license = with licenses; [ gpl3Only lgpl3Only ];
-    maintainers = with maintainers; [ ericsagnes lovesegfault techknowlogick ];
+    license = with licenses; [
+      gpl3Only
+      lgpl3Only
+    ];
+    maintainers = with maintainers; [
+      ericsagnes
+      lovesegfault
+      techknowlogick
+    ];
     platforms = platforms.all;
   };
 }
