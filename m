From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lilypond: fix strictDeps build
Date: Thu, 02 Jan 2025 14:50:08 +0000
Message-ID: <370259.patch.31f2234dd97e@nixpkgs.nixlore.dev>
In-Reply-To: <370259@nixpkgs.nixlore.dev>
References: <370259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370259/commits/31f2234dd97e412de3e81b6f57e5716759906f72
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/lilypond/default.nix | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/misc/lilypond/default.nix b/pkgs/misc/lilypond/default.nix
index 3892a3d733b6..8026936cc9de 100644
--- a/pkgs/misc/lilypond/default.nix
+++ b/pkgs/misc/lilypond/default.nix
@@ -83,33 +83,36 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     autoreconfHook
     bison
+    dblatex
     flex
+    fontforge
+    ghostscript
+    imagemagick
     makeWrapper
     pkg-config
+    python3
+    t1utils
+    tex
+    texi2html
+    texinfo
+    perl
+    rsync
   ];
 
   buildInputs = [
-    ghostscript
-    texinfo
-    imagemagick
-    texi2html
+    flex # FlexLexer.h
     guile
     dblatex
     tex
     zip
     netpbm
-    python3
     gettext
-    perl
     fontconfig
     freetype
     pango
-    fontforge
     help2man
     groff
-    t1utils
     boehmgc
-    rsync
   ];
 
   autoreconfPhase = "NOCONFIGURE=1 sh autogen.sh";
