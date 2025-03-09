From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] viennarna: 2.5.1 -> 2.7.0
Date: Sun, 09 Mar 2025 21:38:55 +0000
Message-ID: <388537.patch.8f04f79b9ca3@nixpkgs.nixlore.dev>
In-Reply-To: <388537@nixpkgs.nixlore.dev>
References: <388537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388537/commits/8f04f79b9ca30bafaa9afe22ff31e26670ae80aa
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/viennarna/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/vi/viennarna/package.nix b/pkgs/by-name/vi/viennarna/package.nix
index 6219ac9a591a..c8e08c2a2d38 100644
--- a/pkgs/by-name/vi/viennarna/package.nix
+++ b/pkgs/by-name/vi/viennarna/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation rec {
   pname = "viennarna";
-  version = "2.5.1";
+  version = "2.7.0";
 
   src = fetchurl {
-    url = "https://www.tbi.univie.ac.at/RNA/download/sourcecode/2_5_x/ViennaRNA-${version}.tar.gz";
-    sha256 = "sha256-BUAEN88VWV4QsaJd9snEiFbzVhMPnR44D6iGa20n9Fc=";
+    url = "https://www.tbi.univie.ac.at/RNA/download/sourcecode/2_7_x/ViennaRNA-${version}.tar.gz";
+    hash = "sha256-mpn9aO04CJTe+01eaooocWKScAKM338W8KBdpujHFHM=";
   };
 
   buildInputs = [
@@ -29,11 +29,11 @@ stdenv.mkDerivation rec {
     "--with-kinwalker"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Prediction and comparison of RNA secondary structures";
     homepage = "https://www.tbi.univie.ac.at/RNA/";
-    license = licenses.unfree;
-    maintainers = with maintainers; [ prusnak ];
-    platforms = platforms.unix;
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ prusnak ];
+    platforms = lib.platforms.unix;
   };
 }
