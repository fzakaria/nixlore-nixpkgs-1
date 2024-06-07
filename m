From: "MilesCranmer" <miles.cranmer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/39] move JULIA_SSL_CA_ROOTS_PATH to shellHook
Date: Fri, 07 Jun 2024 04:06:51 +0000
Message-ID: <317900.patch.eb1bdd801b09@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900/commits/eb1bdd801b09a7a59a2c5414c4fd12aea877090c
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/generic.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index bed1c8c8cc1c..b46e3c1a656a 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -55,13 +55,15 @@ stdenv.mkDerivation rec {
     patchShebangs .
   '';
 
+  shellHook = ''
+    export JULIA_SSL_CA_ROOTS_PATH=""
+  '';
+
   makeFlags = [
     "prefix=$(out)"
   ] ++ lib.optionals stdenv.isDarwin [
     # TODO: figure out how to build deps on darwin
     "USE_BINARYBUILDER=1"
-    # TODO: Figure out why libgit2 complains about certs
-    "JULIA_SSL_CA_ROOTS_PATH=\"\""
   ] ++ lib.optionals (!stdenv.isDarwin) [
     "USE_BINARYBUILDER=0"
   ] ++ lib.optionals stdenv.isx86_64 [
