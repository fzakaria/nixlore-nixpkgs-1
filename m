From: "MilesCranmer" <miles.cranmer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/39] move JULIA_SSL_CA_ROOTS_PATH to preInstallCheck
Date: Fri, 07 Jun 2024 04:06:52 +0000
Message-ID: <317900.patch.bf1d0058e7cd@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900/commits/bf1d0058e7cdd707089914f97bf730d08efb9e4c
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/generic.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index b46e3c1a656a..50b99bc64ec3 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -55,10 +55,6 @@ stdenv.mkDerivation rec {
     patchShebangs .
   '';
 
-  shellHook = ''
-    export JULIA_SSL_CA_ROOTS_PATH=""
-  '';
-
   makeFlags = [
     "prefix=$(out)"
   ] ++ lib.optionals stdenv.isDarwin [
@@ -92,6 +88,7 @@ stdenv.mkDerivation rec {
   installCheckTarget = "testall";
 
   preInstallCheck = ''
+    export JULIA_SSL_CA_ROOTS_PATH=""
     export JULIA_TEST_USE_MULTIPLE_WORKERS="true"
     # Some tests require read/write access to $HOME.
     # And $HOME cannot be equal to $TMPDIR as it causes test failures
