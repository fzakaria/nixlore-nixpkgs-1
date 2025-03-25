From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] lilypond: enable docs
Date: Tue, 25 Mar 2025 19:22:56 +0000
Message-ID: <393173.patch.f731ebd198e1@nixpkgs.nixlore.dev>
In-Reply-To: <393173@nixpkgs.nixlore.dev>
References: <393173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393173/commits/f731ebd198e12d2f8f870aaa4584d29f04290246
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/lilypond/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/lilypond/default.nix b/pkgs/misc/lilypond/default.nix
index bd7b8b95546c..2377cebb484c 100644
--- a/pkgs/misc/lilypond/default.nix
+++ b/pkgs/misc/lilypond/default.nix
@@ -34,10 +34,11 @@
   texliveSmall,
   tex ? texliveSmall.withPackages (
     ps: with ps; [
-      lh
-      metafont
       epsf
       fontinst
+      fontware
+      lh
+      metafont
     ]
   ),
 }:
@@ -69,7 +70,6 @@ stdenv.mkDerivation rec {
   '';
 
   configureFlags = [
-    "--disable-documentation"
     # FIXME: these URW fonts are not OTF, configure reports "URW++ OTF files... no".
     "--with-urwotf-dir=${ghostscript.fonts}/share/fonts"
     "--with-texgyre-dir=${gyre-fonts}/share/fonts/truetype/"
@@ -129,12 +129,16 @@ stdenv.mkDerivation rec {
     supportedFeatures = [ "commit" ];
   };
 
+  # documentation makefile uses "out" for different purposes, hence we explicitly set it to an empty string
+  makeFlags = [ "out=" ];
+
   meta = {
     description = "Music typesetting system";
     homepage = "https://lilypond.org/";
     license = with lib.licenses; [
       gpl3Plus # most code
       gpl3Only # ly/articulate.ly
+      fdl13Plus # docs
       ofl # mf/
     ];
     maintainers = with lib.maintainers; [
