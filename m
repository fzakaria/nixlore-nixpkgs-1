From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] as31: modernize
Date: Thu, 03 Apr 2025 20:41:51 +0000
Message-ID: <395853.patch.19916d3068b2@nixpkgs.nixlore.dev>
In-Reply-To: <395853@nixpkgs.nixlore.dev>
References: <395853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395853/commits/19916d3068b24f64563ab846cebca4e375a6321a
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- replace `rec` with `finalAttrs`
- remove `with lib;` from `meta`
---
 pkgs/by-name/as/as31/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/as/as31/package.nix b/pkgs/by-name/as/as31/package.nix
index 765b1df7603e..5f3104b43907 100644
--- a/pkgs/by-name/as/as31/package.nix
+++ b/pkgs/by-name/as/as31/package.nix
@@ -6,13 +6,13 @@
   bison,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "as31";
   version = "2.3.1";
 
   src = fetchurl {
-    url = "mirror://debian/pool/main/a/as31/${pname}_${version}.orig.tar.gz";
-    name = "${pname}-${version}.tar.gz";
+    url = "mirror://debian/pool/main/a/as31/${finalAttrs.pname}_${finalAttrs.version}.orig.tar.gz";
+    name = "${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
     hash = "sha256-zSEyWHFon5nyq717Mpmdv1XZ5Hz0e8ZABqsP8M83c1U=";
   };
 
@@ -41,12 +41,12 @@ stdenv.mkDerivation rec {
     bison
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://www.pjrc.com/tech/8051/tools/as31-doc.html";
     description = "8031/8051 assembler";
     mainProgram = "as31";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ ];
-    platforms = platforms.unix;
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
   };
-}
+})
