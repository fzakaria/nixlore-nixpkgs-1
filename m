From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnfft: 1.0.7-alpha -> 1.0.7-alpha-unstable-2018-06-04, switch to GitHub
Date: Sun, 27 Apr 2025 21:32:04 +0000
Message-ID: <402373.patch.1b1b8433c72b@nixpkgs.nixlore.dev>
In-Reply-To: <402373@nixpkgs.nixlore.dev>
References: <402373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402373/commits/1b1b8433c72b5141e9c9ba988236e0ec68a82e3f
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pn/pnfft/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pn/pnfft/package.nix b/pkgs/by-name/pn/pnfft/package.nix
index 8d6b9bfcb6d7..484ba9eeba21 100644
--- a/pkgs/by-name/pn/pnfft/package.nix
+++ b/pkgs/by-name/pn/pnfft/package.nix
@@ -1,6 +1,6 @@
 {
   autoreconfHook,
-  fetchurl,
+  fetchFromGitHub,
   fftwMpi,
   gsl,
   lib,
@@ -22,11 +22,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "pnfft-${precision}";
-  version = "1.0.7-alpha";
+  version = "1.0.7-alpha-unstable-2018-06-04";
 
-  src = fetchurl {
-    url = "https://www-user.tu-chemnitz.de/~potts/workgroup/pippig/software/pnfft-${finalAttrs.version}.tar.gz";
-    hash = "sha256-/aVY/1fuMRl1Q2O7bmc5M4aA0taGD+fcQgCdhVYr1no=";
+  src = fetchFromGitHub {
+    owner = "mpip";
+    repo = "pnfft";
+    rev = "a0bb24b8fa8af59c9e599b1cc3914586636d9125";
+    hash = "sha256-Cgusm/zWCLy//3qh/YAXjCZGl+QOnycUjUCQsd1HxvQ=";
   };
 
   outputs = [
@@ -49,6 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs = [ pfft' ];
 
+  enableParallelBuilding = true;
+
   doCheck = true;
 
   meta = {
