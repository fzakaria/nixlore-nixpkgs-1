From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] viennarna: use dlib sources from nixpkgs
Date: Mon, 10 Mar 2025 20:45:38 +0000
Message-ID: <388805.patch.607b2513c1b9@nixpkgs.nixlore.dev>
In-Reply-To: <388805@nixpkgs.nixlore.dev>
References: <388805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388805/commits/607b2513c1b9f76b0a954525a7f6f75f79e6223d
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/viennarna/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/vi/viennarna/package.nix b/pkgs/by-name/vi/viennarna/package.nix
index c8e08c2a2d38..61cf15ea0db0 100644
--- a/pkgs/by-name/vi/viennarna/package.nix
+++ b/pkgs/by-name/vi/viennarna/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  dlib,
   gsl,
   mpfr,
   perl,
@@ -17,6 +18,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-mpn9aO04CJTe+01eaooocWKScAKM338W8KBdpujHFHM=";
   };
 
+  # use nixpkgs dlib sources instead of bundled ones
+  # using dlib-19.24.8 fixes the build with modern compilers (such as clang-19)
+  postPatch = ''
+    rm -rf ./src/dlib-19.24
+    cp -a ${dlib.src} ./src/dlib-19.24
+    find ./src/dlib-19.24 -type d -exec chmod +w {} \;
+  '';
+
   buildInputs = [
     gsl
     mpfr
