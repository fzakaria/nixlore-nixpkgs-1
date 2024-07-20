From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] [squashme] rename linkBS to linkBootstrap
Date: Sat, 20 Jul 2024 04:35:55 +0000
Message-ID: <328582.patch.3cf427ebe33c@nixpkgs.nixlore.dev>
In-Reply-To: <328582@nixpkgs.nixlore.dev>
References: <328582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328582/commits/3cf427ebe33c0e3ab254545b1fe43fe755a0e4ab
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/freebsd/default.nix | 50 ++++++++++++++++-----------------
 1 file changed, 25 insertions(+), 25 deletions(-)

diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index 80251015df11..2a2259e84012 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -46,7 +46,7 @@ let
     }
   );
 
-  linkBS = (
+  linkBootstrap = (
     attrs:
     derivation (
       attrs
@@ -55,19 +55,19 @@ let
         name = attrs.name or (builtins.baseNameOf (builtins.elemAt attrs.paths 0));
         src = bootstrapArchive;
         builder = "${bootstrapArchive}/bin/bash";
-        args = [ ./linkBS.sh ];
+        args = [ ./linkBootstrap.sh ];
         PATH = "${bootstrapArchive}/bin";
         paths = attrs.paths;
       }
     )
   );
 
-  # commented linkBS entries are provided but unused
+  # commented linkBootstrap entries are provided but unused
   bootstrapTools = {
     expand-response-params = "";
-    bsdcp = linkBS { paths = [ "bin/bsdcp" ]; };
-    patchelf = linkBS { paths = [ "bin/patchelf" ]; };
-    bash = linkBS {
+    bsdcp = linkBootstrap { paths = [ "bin/bsdcp" ]; };
+    patchelf = linkBootstrap { paths = [ "bin/patchelf" ]; };
+    bash = linkBootstrap {
       paths = [
         "bin/bash"
         "bin/sh"
@@ -75,13 +75,13 @@ let
       shell = "bin/bash";
       shellPath = "/bin/bash";
     };
-    curl = linkBS {
+    curl = linkBootstrap {
       paths = [
         "bin/curl"
       ];
     };
     llvmPackages = {
-      clang-unwrapped = linkBS {
+      clang-unwrapped = linkBootstrap {
         paths = [
           "bin/clang"
           "bin/clang++"
@@ -89,7 +89,7 @@ let
         ];
         version = "16";
       };
-      libunwind = linkBS {
+      libunwind = linkBootstrap {
         name = "libunwind";
         paths = [
           "lib/libunwind.a"
@@ -100,7 +100,7 @@ let
         ];
       };
     };
-    coreutils = linkBS {
+    coreutils = linkBootstrap {
       name = "coreutils";
       paths = map (str: "bin/" + str) [
         "base64"
@@ -201,7 +201,7 @@ let
         "["
       ];
     };
-    diffutils = linkBS {
+    diffutils = linkBootstrap {
       name = "diffutils";
       paths = map (str: "bin/" + str) [
         "diff"
@@ -210,45 +210,45 @@ let
         #"sdiff"
       ];
     };
-    findutils = linkBS {
+    findutils = linkBootstrap {
       name = "findutils";
       paths = [
         "bin/find"
         "bin/xargs"
       ];
     };
-    iconv = linkBS { paths = [ "bin/iconv" ]; };
-    patch = linkBS { paths = [ "bin/patch" ]; };
-    gnutar = linkBS { paths = [ "bin/tar" ]; };
-    gawk = linkBS {
+    iconv = linkBootstrap { paths = [ "bin/iconv" ]; };
+    patch = linkBootstrap { paths = [ "bin/patch" ]; };
+    gnutar = linkBootstrap { paths = [ "bin/tar" ]; };
+    gawk = linkBootstrap {
       paths = [
         "bin/awk"
         "bin/gawk"
       ];
     };
-    gnumake = linkBS { paths = [ "bin/make" ]; };
-    gnugrep = linkBS {
+    gnumake = linkBootstrap { paths = [ "bin/make" ]; };
+    gnugrep = linkBootstrap {
       paths = [
         "bin/grep"
         "bin/egrep"
         "bin/fgrep"
       ];
     };
-    gnused = linkBS { paths = [ "bin/sed" ]; };
-    gzip = linkBS {
+    gnused = linkBootstrap { paths = [ "bin/sed" ]; };
+    gzip = linkBootstrap {
       paths = [
         "bin/gzip"
         #"bin/gunzip"
       ];
     };
-    bzip2 = linkBS { paths = [ "bin/bzip2" ]; };
-    xz = linkBS {
+    bzip2 = linkBootstrap { paths = [ "bin/bzip2" ]; };
+    xz = linkBootstrap {
       paths = [
         "bin/xz"
         "bin/unxz"
       ];
     };
-    binutils-unwrapped = linkBS {
+    binutils-unwrapped = linkBootstrap {
       name = "binutils";
       paths = map (str: "bin/" + str) [
         "ld"
@@ -269,8 +269,8 @@ let
       ];
     };
     freebsd = {
-      locales = linkBS { paths = [ "share/locale" ]; };
-      libc = linkBS {
+      locales = linkBootstrap { paths = [ "share/locale" ]; };
+      libc = linkBootstrap {
         name = "bootstrapLibs";
         paths = [
           "lib"
