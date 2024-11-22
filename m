From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] sydbox: format with nixfmt
Date: Fri, 22 Nov 2024 06:14:01 +0000
Message-ID: <358071.patch.90e103ab8cd3@nixpkgs.nixlore.dev>
In-Reply-To: <358071@nixpkgs.nixlore.dev>
References: <358071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358071/commits/90e103ab8cd3c88f9286363c4f542718be7a2cae
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d1455f5bce93f6f0343bc03bce3c58e2aaa42d2f)
---
 pkgs/by-name/sy/sydbox/package.nix | 71 ++++++++++++++++++------------
 1 file changed, 44 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/sy/sydbox/package.nix b/pkgs/by-name/sy/sydbox/package.nix
index 7bcb0c565974..a5566dda5657 100644
--- a/pkgs/by-name/sy/sydbox/package.nix
+++ b/pkgs/by-name/sy/sydbox/package.nix
@@ -1,24 +1,32 @@
-{ lib
-, stdenv
-, fetchurl
-, pkg-config
-, autoreconfHook
-, python3
-, perl
-, libxslt
-, docbook_xsl
-, docbook_xml_dtd_42
-, libseccomp
-, installTests ? true, gnumake, which
-, debugBuild ? false, libunwind
+{
+  lib,
+  stdenv,
+  autoreconfHook,
+  docbook_xml_dtd_42,
+  docbook_xsl,
+  fetchurl,
+  gnumake,
+  libseccomp,
+  libunwind,
+  libxslt,
+  perl,
+  pkg-config,
+  python3,
+  which,
+  debugBuild ? false,
+  installTests ? true,
 }:
 
 stdenv.mkDerivation rec {
   pname = "sydbox-1";
   version = "2.2.0";
 
-  outputs = [ "out" "dev" "man" "doc" ]
-    ++ lib.optional installTests "installedTests";
+  outputs = [
+    "out"
+    "dev"
+    "man"
+    "doc"
+  ] ++ lib.optional installTests "installedTests";
 
   src = fetchurl {
     url = "https://git.exherbo.org/${pname}.git/snapshot/${pname}-${version}.tar.xz";
@@ -35,9 +43,11 @@ stdenv.mkDerivation rec {
     docbook_xml_dtd_42
   ];
 
-  buildInputs = [
-    libseccomp
-  ] ++ lib.optional debugBuild libunwind
+  buildInputs =
+    [
+      libseccomp
+    ]
+    ++ lib.optional debugBuild libunwind
     ++ lib.optionals installTests [
       gnumake
       python3
@@ -47,9 +57,12 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  configureFlags = [ ]
-    ++ lib.optionals installTests [ "--enable-installed-tests"
-      "--libexecdir=${placeholder "installedTests"}/libexec" ]
+  configureFlags =
+    [ ]
+    ++ lib.optionals installTests [
+      "--enable-installed-tests"
+      "--libexecdir=${placeholder "installedTests"}/libexec"
+    ]
     ++ lib.optional debugBuild "--enable-debug";
 
   makeFlags = [ "SYD_INCLUDEDIR=${stdenv.cc.libc.dev}/include" ];
@@ -60,12 +73,16 @@ stdenv.mkDerivation rec {
     make -C syd check
   '';
 
-  postInstall = if installTests then ''
-    moveToOutput bin/syd-test $installedTests
-  '' else ''
-    # Tests are installed despite --disable-installed-tests
-    rm -r $out/bin/syd-test $out/libexec
-  '';
+  postInstall =
+    if installTests then
+      ''
+        moveToOutput bin/syd-test $installedTests
+      ''
+    else
+      ''
+        # Tests are installed despite --disable-installed-tests
+        rm -r $out/bin/syd-test $out/libexec
+      '';
 
   meta = with lib; {
     homepage = "https://sydbox.exherbo.org/";
