From: "Samuel Tardieu" <sam@rfc1149.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddd: 3.3.12 -> 3.4.1
Date: Sat, 24 Aug 2024 22:15:14 +0000
Message-ID: <337102.patch.10666c9a258a@nixpkgs.nixlore.dev>
In-Reply-To: <337102@nixpkgs.nixlore.dev>
References: <337102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337102/commits/10666c9a258ad8aa39c9fe4be44f6a39c441fd86
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/ddd/default.nix | 16 ++++------------
 pkgs/development/tools/misc/ddd/gcc44.patch | 11 -----------
 2 files changed, 4 insertions(+), 23 deletions(-)
 delete mode 100644 pkgs/development/tools/misc/ddd/gcc44.patch

diff --git a/pkgs/development/tools/misc/ddd/default.nix b/pkgs/development/tools/misc/ddd/default.nix
index 10f3fa161f73..a6d00a904300 100644
--- a/pkgs/development/tools/misc/ddd/default.nix
+++ b/pkgs/development/tools/misc/ddd/default.nix
@@ -1,21 +1,13 @@
-{lib, stdenv, fetchurl, motif, ncurses, libX11, libXt}:
+{lib, stdenv, fetchurl, motif, ncurses, libX11, libXt, libXft, libXaw}:
 
 stdenv.mkDerivation rec {
   pname = "ddd";
-  version = "3.3.12";
+  version = "3.4.1";
   src = fetchurl {
     url = "mirror://gnu/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "0p5nx387857w3v2jbgvps2p6mlm0chajcdw5sfrddcglsxkwvmis";
+    hash = "sha256-uHUXpsP5YRVmNH4oOiz5Mfo2mRm1U1NqIjXmNAL07ok=";
   };
-  buildInputs = [motif ncurses libX11 libXt];
-  configureFlags = [ "--with-x" ];
-
-  patches = [
-    # http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=504868
-    ./gcc44.patch
-  ];
-
-  env.NIX_CFLAGS_COMPILE = "-fpermissive";
+  buildInputs = [motif ncurses libX11 libXt libXft libXaw];
 
   postInstall = ''
     install -D icons/ddd.xpm $out/share/pixmaps/ddd.xpm
diff --git a/pkgs/development/tools/misc/ddd/gcc44.patch b/pkgs/development/tools/misc/ddd/gcc44.patch
deleted file mode 100644
index c4e4004b12e0..000000000000
--- a/pkgs/development/tools/misc/ddd/gcc44.patch
+++ /dev/null
@@ -1,11 +0,0 @@
-http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=504868
---- a/ddd/strclass.C~ 2008-11-07 17:57:13.000000000 +0000
-+++ b/ddd/strclass.C  2008-11-07 17:57:27.000000000 +0000
-@@ -39,6 +39,7 @@
- #include <ctype.h>
- #include <limits.h>
- #include <new>
-+#include <cstdio>
- #include <stdlib.h>
- 
- void string::error(const char* msg) const
