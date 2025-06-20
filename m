From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] ats2: fix build
Date: Fri, 20 Jun 2025 20:50:56 +0000
Message-ID: <418539.patch.05b17ac3606f@nixpkgs.nixlore.dev>
In-Reply-To: <418539@nixpkgs.nixlore.dev>
References: <418539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418539/commits/05b17ac3606f73183f4b7a852e5fddaa3bf61ff3
X-GitHub-Login: leeaustinadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 617a1010b506fb99bfc77358d1173be627dc2564)
---
 pkgs/by-name/at/ats2/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/at/ats2/package.nix b/pkgs/by-name/at/ats2/package.nix
index dfe6fe406525..8a648c98238d 100644
--- a/pkgs/by-name/at/ats2/package.nix
+++ b/pkgs/by-name/at/ats2/package.nix
@@ -37,9 +37,18 @@ stdenv.mkDerivation rec {
     hash = "sha256-UWgDjFojPBYgykrCrJyYvVWY+Gc5d4aRGjTWjc528AM=";
   };
 
-  postPatch = lib.optionalString stdenv.cc.isClang ''
-    sed -i 's/gcc/clang/g' utils/*/DATS/atscc_util.dats
-  '';
+  postPatch =
+    ''
+      for i in cstream intinf libgmp libjson-c libpcre; do
+        ln -sf ../../../../../share/Makefile.gen contrib/atscntrb/atscntrb-hx-$i/SATS/DOCUGEN/Makefile.gen
+      done
+      for i in libcairo libsdl2; do
+        ln -sf ../../../../../../share/Makefile.gen npm-utils/contrib/atscntrb/atscntrb-hx-$i/SATS/DOCUGEN/Makefile.gen
+      done
+    ''
+    + lib.optionalString stdenv.cc.isClang ''
+      sed -i 's/gcc/clang/g' utils/*/DATS/atscc_util.dats
+    '';
 
   buildInputs = [ gmp ];
 
