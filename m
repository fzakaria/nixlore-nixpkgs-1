From: "MilesCranmer" <miles.cranmer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/39] skip more errors on darwin
Date: Fri, 07 Jun 2024 04:06:47 +0000
Message-ID: <317900.patch.c94b6800ce33@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900/commits/c94b6800ce3319be9552d0538c788f8c9629d573
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/generic.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index 1bf88ece7048..2312175aa4dd 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -58,6 +58,7 @@ stdenv.mkDerivation rec {
   makeFlags = [
     "prefix=$(out)"
   ] ++ lib.optionals stdenv.isDarwin [
+    # TODO: figure out how to build deps on darwin
     "USE_BINARYBUILDER=1"
   ] ++ lib.optionals (!stdenv.isDarwin) [
     "USE_BINARYBUILDER=0"
@@ -70,7 +71,9 @@ stdenv.mkDerivation rec {
 
   NIX_CFLAGS_COMPILE = [] ++ lib.optionals stdenv.isDarwin [
     "-Wno-error=implicit-function-declaration"
+    "-Wno-elaborated-enum-base"
   ];
+  # TODO: figure out how to re-enable these as errors?
 
   # remove forbidden reference to $TMPDIR
   preFixup = ''
