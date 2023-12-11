From: "RegEM" <RegEM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] add cmake to nativeBuildInputs
Date: Mon, 11 Dec 2023 03:41:41 +0000
Message-ID: <273472.patch.e18f34d483dd@nixpkgs.nixlore.dev>
In-Reply-To: <273472@nixpkgs.nixlore.dev>
References: <273472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273472/commits/e18f34d483dd45060c72220ab898f81ef6729840
X-GitHub-Login: RegEM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fftw/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/fftw/default.nix b/pkgs/development/libraries/fftw/default.nix
index 026c1f3ed063..d8a944a6dfd6 100644
--- a/pkgs/development/libraries/fftw/default.nix
+++ b/pkgs/development/libraries/fftw/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional withDoc "info"; # it's dev-doc only
   outputBin = "dev"; # fftw-wisdom
 
-  nativeBuildInputs = [ gfortran ];
+  nativeBuildInputs = [ cmake gfortran ];
 
   buildInputs = lib.optionals stdenv.cc.isClang [
     # TODO: This may mismatch the LLVM version sin the stdenv, see #79818.
