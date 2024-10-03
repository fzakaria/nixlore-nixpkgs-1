From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] adolc: fix clang build
Date: Thu, 03 Oct 2024 01:22:00 +0000
Message-ID: <346040.patch.347a87376bfc@nixpkgs.nixlore.dev>
In-Reply-To: <346040@nixpkgs.nixlore.dev>
References: <346040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346040/commits/347a87376bfc1e64b5e0fc80580bcd365e8ad939
X-GitHub-Login: vandrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/adolc/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/science/math/adolc/default.nix b/pkgs/applications/science/math/adolc/default.nix
index ecc920a2f8cf..31955562a767 100644
--- a/pkgs/applications/science/math/adolc/default.nix
+++ b/pkgs/applications/science/math/adolc/default.nix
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
