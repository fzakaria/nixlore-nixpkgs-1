From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] texi2html: modernize
Date: Tue, 06 May 2025 07:17:11 +0000
Message-ID: <404576.patch.d2da08cc365b@nixpkgs.nixlore.dev>
In-Reply-To: <404576@nixpkgs.nixlore.dev>
References: <404576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404576/commits/d2da08cc365b3b235164614bf0ae08fe8d845d01
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/texi2html/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/te/texi2html/package.nix b/pkgs/by-name/te/texi2html/package.nix
index e96a78cde695..6efe57a9a135 100644
--- a/pkgs/by-name/te/texi2html/package.nix
+++ b/pkgs/by-name/te/texi2html/package.nix
@@ -8,13 +8,13 @@
   buildPackages,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "texi2html";
   version = "5.0";
 
   src = fetchurl {
-    url = "mirror://savannah/texi2html/${pname}-${version}.tar.bz2";
-    sha256 = "1yprv64vrlcbksqv25asplnjg07mbq38lfclp1m5lj8cw878pag8";
+    url = "mirror://savannah/texi2html/texi2html-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-6KmLDuIMSVpquJQ5igZe9YAnLb1aFbGxnovRvInZ+fo=";
   };
 
   strictDeps = true;
@@ -41,12 +41,12 @@ stdenv.mkDerivation rec {
     versionCheckHook
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Perl script which converts Texinfo source files to HTML output";
     mainProgram = "texi2html";
     homepage = "https://www.nongnu.org/texi2html/";
-    license = licenses.gpl2;
-    maintainers = [ maintainers.marcweber ];
-    platforms = platforms.unix;
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.marcweber ];
+    platforms = lib.platforms.unix;
   };
-}
+})
