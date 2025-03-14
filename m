From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] freebsd.geom: split outputs; link gpart manpage
Date: Fri, 14 Mar 2025 00:42:56 +0000
Message-ID: <389696.patch.9543cc5eccc0@nixpkgs.nixlore.dev>
In-Reply-To: <389696@nixpkgs.nixlore.dev>
References: <389696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389696/commits/9543cc5eccc04ec6f6f863600a913b4b83d9d639
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/geom.nix    | 18 ++++++++++++++++++
 pkgs/os-specific/bsd/freebsd/pkgs/libgeom.nix |  7 +++++++
 2 files changed, 25 insertions(+)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/geom.nix b/pkgs/os-specific/bsd/freebsd/pkgs/geom.nix
index 552d2e420120..3eb46ee32217 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/geom.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/geom.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   mkDerivation,
   libgeom,
   libufs,
@@ -18,6 +19,12 @@ let
       "sys/opencrypto"
     ];
 
+    outputs = [
+      "out"
+      "man"
+      "debug"
+    ];
+
     # libgeom needs sbuf and bsdxml but linker doesn't know that
     buildInputs = [
       libgeom
@@ -37,8 +44,19 @@ mkDerivation {
     "lib/Makefile.inc"
     "lib/geom"
   ];
+  outputs = [
+    "out"
+    "man"
+    "debug"
+  ];
 
   GEOM_CLASS_DIR = "${libs}/lib";
 
+  # link in man pages from libs
+  postInstall = ''
+    mkdir -p $man/share/man/man8
+    ln -s ${lib.getMan libs}/share/man/man8/*.8* $man/share/man/man8/
+  '';
+
   buildInputs = [ libgeom ];
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libgeom.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libgeom.nix
index 295d9d75c537..8a904453288a 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libgeom.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libgeom.nix
@@ -5,6 +5,13 @@
 }:
 mkDerivation {
   path = "lib/libgeom";
+
+  outputs = [
+    "out"
+    "man"
+    "debug"
+  ];
+
   buildInputs = [
     libbsdxml
     libsbuf
