From: "Daphne Preston-Kendal" <github@dpk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] scheme48: 1.9.2 -> 1.9.3 (#383638)
Date: Sat, 01 Feb 2025 08:22:31 +0000
Message-ID: <378470.patch.b7975b946a0b@nixpkgs.nixlore.dev>
In-Reply-To: <378470@nixpkgs.nixlore.dev>
References: <378470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378470/commits/b7975b946a0b594c2a7e5dcf03f0cab6df0dda06
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* scheme48: 1.9.2 -> 1.9.3

* Update pkgs/by-name/sc/scheme48/package.nix

Co-authored-by: Peder Bergebakken Sundt <pbsds@hotmail.com>

---------

Co-authored-by: Peder Bergebakken Sundt <pbsds@hotmail.com>
---
 pkgs/by-name/sc/scheme48/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scheme48/package.nix b/pkgs/by-name/sc/scheme48/package.nix
index 72cdfe8fc908..e7a993354470 100644
--- a/pkgs/by-name/sc/scheme48/package.nix
+++ b/pkgs/by-name/sc/scheme48/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "scheme48";
-  version = "1.9.2";
+  version = "1.9.3";
 
   src = fetchurl {
     url = "https://s48.org/${version}/scheme48-${version}.tgz";
-    sha256 = "1x4xfm3lyz2piqcw1h01vbs1iq89zq7wrsfjgh3fxnlm1slj2jcw";
+    sha256 = "bvWp8/yhQRCw+DG0WAHRH5vftnmdl2qhLk+ICdrzkEw=";
   };
 
   # Make more reproducible by removing build user and date.
@@ -27,6 +27,16 @@ stdenv.mkDerivation rec {
     ];
   };
 
+  # Don't build or install documentation, which depends on pdflatex,
+  # tex2page, and probably other things for which there is no nixpkgs
+  # derivation available
+  buildPhase = ''
+    runHook preBuild
+    make vm image libscheme48 script-interpreter go
+    runHook postBuild
+  '';
+  installTargets = "install-no-doc";
+
   meta = with lib; {
     homepage = "https://s48.org/";
     description = "Scheme 48 interpreter for R5RS";
