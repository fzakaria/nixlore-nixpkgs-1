From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] lilypond: enable strictDeps
Date: Tue, 25 Mar 2025 19:22:54 +0000
Message-ID: <393173.patch.9ec03f822341@nixpkgs.nixlore.dev>
In-Reply-To: <393173@nixpkgs.nixlore.dev>
References: <393173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393173/commits/9ec03f822341afbe050dafa3a21e4f6e0508b14a
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/lilypond/default.nix | 53 +++++++++++++++++++---------------
 1 file changed, 30 insertions(+), 23 deletions(-)

diff --git a/pkgs/misc/lilypond/default.nix b/pkgs/misc/lilypond/default.nix
index c126ad08128f..accba97801c3 100644
--- a/pkgs/misc/lilypond/default.nix
+++ b/pkgs/misc/lilypond/default.nix
@@ -7,9 +7,12 @@
   texinfo,
   imagemagick,
   texi2html,
+  extractpdfmark,
   guile,
   python3,
   gettext,
+  glib,
+  gmp,
   flex,
   perl,
   bison,
@@ -21,9 +24,6 @@
   pango,
   fontforge,
   help2man,
-  zip,
-  netpbm,
-  groff,
   freefont_ttf,
   makeFontsConf,
   makeWrapper,
@@ -81,36 +81,43 @@ stdenv.mkDerivation rec {
     export HOME=$TMPDIR/home
   '';
 
+  strictDeps = true;
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     bison
-    flex
+    dblatex
+    extractpdfmark
+    flex # for flex binary
+    fontconfig
+    fontforge
+    gettext
+    ghostscript
+    guile
+    help2man
+    imagemagick
     makeWrapper
+    perl
     pkg-config
+    python3
+    rsync
+    t1utils
+    tex
+    texi2html
+    texinfo
   ];
 
   buildInputs = [
-    ghostscript
-    texinfo
-    imagemagick
-    texi2html
-    guile
-    dblatex
-    tex
-    zip
-    netpbm
-    python3
-    gettext
-    perl
-    fontconfig
+    boehmgc
+    flex # FlexLexer.h
     freetype
+    glib
+    gmp
     pango
-    fontforge
-    help2man
-    groff
-    t1utils
-    boehmgc
-    rsync
   ];
 
   autoreconfPhase = "NOCONFIGURE=1 sh autogen.sh";
