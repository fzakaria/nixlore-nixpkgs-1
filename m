From: "Markus Kowalewski" <markus.kowalewski@fysik.su.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] plumed: allow for ILP64 builds
Date: Thu, 21 Dec 2023 10:03:01 +0000
Message-ID: <275796.patch.ab60937b1d19@nixpkgs.nixlore.dev>
In-Reply-To: <275796@nixpkgs.nixlore.dev>
References: <275796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275796/commits/ab60937b1d19457d2fa8eb23dffd10cc9934577a
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/chemistry/plumed/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/science/chemistry/plumed/default.nix b/pkgs/development/libraries/science/chemistry/plumed/default.nix
index b825c8270d62..2d1388b3008a 100644
--- a/pkgs/development/libraries/science/chemistry/plumed/default.nix
+++ b/pkgs/development/libraries/science/chemistry/plumed/default.nix
@@ -4,8 +4,6 @@
 , blas
 }:
 
-assert !blas.isILP64;
-
 stdenv.mkDerivation rec {
   pname = "plumed";
   version = "2.9.0";
@@ -21,6 +19,8 @@ stdenv.mkDerivation rec {
     patchShebangs .
   '';
 
+  configureFlags = [] ++ lib.optional blas.isILP64 "--enable-ilp64";
+
   buildInputs = [ blas ];
 
   enableParallelBuilding = true;
