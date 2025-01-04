From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ecl: passthru clang when stdenv.cc.isClang
Date: Sat, 04 Jan 2025 21:16:16 +0000
Message-ID: <370969.patch.779d0063f62f@nixpkgs.nixlore.dev>
In-Reply-To: <370969@nixpkgs.nixlore.dev>
References: <370969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370969/commits/779d0063f62f561eaa83b978f51ad252c4e4c030
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ecl/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/ecl/default.nix b/pkgs/development/compilers/ecl/default.nix
index 3f74941adb72..8697dccdcc5f 100644
--- a/pkgs/development/compilers/ecl/default.nix
+++ b/pkgs/development/compilers/ecl/default.nix
@@ -13,11 +13,15 @@
   makeWrapper,
   noUnicode ? false,
   gcc,
+  clang,
   threadSupport ? true,
   useBoehmgc ? false,
   boehmgc,
 }:
 
+let
+  cc = if stdenv.cc.isClang then clang else gcc;
+in
 stdenv.mkDerivation rec {
   pname = "ecl";
   version = "24.5.10";
@@ -39,7 +43,7 @@ stdenv.mkDerivation rec {
       libffi
       gmp
       mpfr
-      gcc
+      cc
       # replaces ecl's own gc which other packages can depend on, thus propagated
     ]
     ++ lib.optionals useBoehmgc [
@@ -80,8 +84,8 @@ stdenv.mkDerivation rec {
     sed -e 's/@[-a-zA-Z_]*@//g' -i $out/bin/ecl-config
     wrapProgram "$out/bin/ecl" --prefix PATH ':' "${
       lib.makeBinPath [
-        gcc # for the C compiler
-        gcc.bintools.bintools # for ar
+        cc # for the C compiler
+        cc.bintools.bintools # for ar
       ]
     }"
   '';
