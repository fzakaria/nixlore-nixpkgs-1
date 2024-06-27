From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] openblas: use `finalAttrs` pattern
Date: Thu, 27 Jun 2024 12:57:10 +0000
Message-ID: <322906.patch.6de9d6bc3318@nixpkgs.nixlore.dev>
In-Reply-To: <322906@nixpkgs.nixlore.dev>
References: <322906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322906/commits/6de9d6bc331884d5ea5ce2993aee84a2ab2b3420
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/openblas/default.nix           | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index 02088312337e..a7700f442057 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -150,7 +150,7 @@ let
   shlibExt = stdenv.hostPlatform.extensions.sharedLibrary;
 
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "openblas";
   version = "0.3.27";
 
@@ -162,7 +162,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "OpenMathLib";
     repo = "OpenBLAS";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-VKDFSPwHGZMa2DoOXbSKNQRsl07LatMLK1lHVcEep8U=";
   };
 
@@ -266,7 +266,7 @@ stdenv.mkDerivation rec {
           for alias in blas cblas lapack; do
             cat <<EOF > $out/lib/pkgconfig/$alias.pc
       Name: $alias
-      Version: ${version}
+      Version: ${finalAttrs.version}
       Description: $alias provided by the OpenBLAS package.
       Cflags: -I$dev/include
       Libs: -L$out/lib -lopenblas
@@ -311,4 +311,4 @@ stdenv.mkDerivation rec {
     platforms = lib.attrNames configs;
     maintainers = with lib.maintainers; [ ttuegel ];
   };
-}
+})
