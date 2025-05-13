From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pong3d: fix build
Date: Tue, 13 May 2025 19:59:47 +0000
Message-ID: <406844.patch.f45177459c64@nixpkgs.nixlore.dev>
In-Reply-To: <406844@nixpkgs.nixlore.dev>
References: <406844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406844/commits/f45177459c64777ad22b5aebd2f4b2e0672b3da6
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pong3d/package.nix | 32 ++++++++++++++++++++++--------
 1 file changed, 24 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/po/pong3d/package.nix b/pkgs/by-name/po/pong3d/package.nix
index 32614d8db292..d94b42d23303 100644
--- a/pkgs/by-name/po/pong3d/package.nix
+++ b/pkgs/by-name/po/pong3d/package.nix
@@ -2,28 +2,44 @@
   lib,
   stdenv,
   fetchurl,
+
   libX11,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "3dpong";
   version = "0.5";
+
   src = fetchurl {
-    url = "ftp://ftp.tuxpaint.org/unix/x/3dpong/src/3dpong-${version}.tar.gz";
-    sha256 = "1ibb79sbzlbn4ra3n0qk22gqr6fg7q0jy6cm0wg2qj4z64c7hmdi";
+    url = "https://tuxpaint.org/ftp/unix/x/3dpong/src/3dpong-${finalAttrs.version}.tar.gz";
+    hash = "sha256-sVV4GDGfSCweB5UZLwE+z5mMnxATAztUJnbRv3Q6a8U=";
   };
 
-  buildInputs = [ libX11 ];
+  postPatch = ''
+    substituteInPlace src/3dpong.c --replace-fail \
+      "#include <stdio.h>" \
+      "#include <stdio.h>
+       #include <unistd.h>"
+
+    substituteInPlace src/randnum.c --replace-fail \
+      "#include <stdio.h>" \
+      "#include <stdio.h>
+       #include <stdlib.h>"
 
-  preConfigure = ''
-    sed -i s,/usr/local,$out, Makefile
-    mkdir -p $out/bin
+    substituteInPlace src/text.c --replace-fail \
+      "#include <X11/Xlib.h>" \
+      "#include <X11/Xlib.h>
+       #include <string.h>"
   '';
 
+  buildInputs = [ libX11 ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
   meta = {
     homepage = "http://www.newbreedsoftware.com/3dpong/";
     description = "One or two player 3d sports game based on Pong from Atari";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
   };
-}
+})
