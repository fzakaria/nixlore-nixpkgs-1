From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plumed: allow for ILP64 builds
Date: Mon, 15 Jul 2024 22:58:42 +0000
Message-ID: <327503.patch.5e6a49cf69de@nixpkgs.nixlore.dev>
In-Reply-To: <327503@nixpkgs.nixlore.dev>
References: <327503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327503/commits/5e6a49cf69dede3154c16647b6d4a9a297412f52
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Markus Kowalewski <markus.kowalewski@fysik.su.se>
---
 .../libraries/science/chemistry/plumed/default.nix           | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/science/chemistry/plumed/default.nix b/pkgs/development/libraries/science/chemistry/plumed/default.nix
index b70d2146b2da..1601992b2ae4 100644
--- a/pkgs/development/libraries/science/chemistry/plumed/default.nix
+++ b/pkgs/development/libraries/science/chemistry/plumed/default.nix
@@ -4,8 +4,6 @@
 , blas
 }:
 
-assert !blas.isILP64;
-
 stdenv.mkDerivation rec {
   pname = "plumed";
   version = "2.9.1";
@@ -20,6 +18,9 @@ stdenv.mkDerivation rec {
   postPatch = ''
     patchShebangs .
   '';
+  configureFlags = [
+    (lib.enableFeature blas.isILP64 "ilp64")
+  ];
 
   buildInputs = [ blas ];
 
