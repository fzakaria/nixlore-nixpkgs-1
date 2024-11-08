From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] adolc: fix clang build
Date: Fri, 08 Nov 2024 23:55:53 +0000
Message-ID: <354642.patch.b2f43234a2c3@nixpkgs.nixlore.dev>
In-Reply-To: <354642@nixpkgs.nixlore.dev>
References: <354642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354642/commits/b2f43234a2c304a50c4e784e453492cd0028ce33
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adolc/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ad/adolc/package.nix b/pkgs/by-name/ad/adolc/package.nix
index ecc920a2f8cf..31955562a767 100644
--- a/pkgs/by-name/ad/adolc/package.nix
+++ b/pkgs/by-name/ad/adolc/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  llvmPackages,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -17,6 +18,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [ "--with-openmp-flag=-fopenmp" ];
 
+  buildInputs = lib.optional stdenv.cc.isClang llvmPackages.openmp;
+
   meta = with lib; {
     description = "Automatic Differentiation of C/C++";
     homepage = "https://github.com/coin-or/ADOL-C";
