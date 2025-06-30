From: =?utf-8?q?Arcadio_Rubio_Garc=C3=ADa?= <arcadio@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] star: cleanup and enable x86_64-darwin
Date: Mon, 30 Jun 2025 05:00:08 +0000
Message-ID: <421164.patch.9c5314194b5d@nixpkgs.nixlore.dev>
In-Reply-To: <421164@nixpkgs.nixlore.dev>
References: <421164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421164/commits/9c5314194b5d98794353caa101c7f921b9f31441
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/star/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/star/package.nix b/pkgs/by-name/st/star/package.nix
index 0bd0790ddd23..82f7e35be438 100644
--- a/pkgs/by-name/st/star/package.nix
+++ b/pkgs/by-name/st/star/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   xxd,
   zlib,
+  llvmPackages
 }:
 
 stdenv.mkDerivation rec {
@@ -21,7 +22,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ xxd ];
 
-  buildInputs = [ zlib ];
+  buildInputs = [ zlib ] ++ lib.optionals stdenv.isDarwin [ llvmPackages.openmp ];
 
   buildFlags = [
     "STAR"
