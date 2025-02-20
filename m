From: "Daphne Preston-Kendal" <git@dpk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] scheme48: 1.9.2 -> 1.9.3
Date: Thu, 20 Feb 2025 12:02:31 +0000
Message-ID: <383638.patch.0288c6afba3f@nixpkgs.nixlore.dev>
In-Reply-To: <383638@nixpkgs.nixlore.dev>
References: <383638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383638/commits/0288c6afba3f84f4a4ed8dc4f11d448be0fdef82
X-GitHub-Login: dpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scheme48/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scheme48/package.nix b/pkgs/by-name/sc/scheme48/package.nix
index 72cdfe8fc908..a1bcb9b04b52 100644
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
@@ -27,6 +27,14 @@ stdenv.mkDerivation rec {
     ];
   };
 
+  # Don't build or install documentation, which depends on pdflatex,
+  # tex2page, and probably other things for which there is no nixpkgs
+  # derivation available
+  buildPhase = ''
+    make vm image libscheme48 script-interpreter go
+  '';
+  installTargets = "install-no-doc";
+
   meta = with lib; {
     homepage = "https://s48.org/";
     description = "Scheme 48 interpreter for R5RS";
