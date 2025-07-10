From: "Nadia Holmquist Pedersen" <nadia@nhp.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] armips: build with Clang instead of GCC 10, run tests
Date: Thu, 10 Jul 2025 16:47:18 +0000
Message-ID: <424100.patch.d0c39b61cdb9@nixpkgs.nixlore.dev>
In-Reply-To: <424100@nixpkgs.nixlore.dev>
References: <424100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424100/commits/d0c39b61cdb9c651750070f9d643f66d322d24af
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/armips/package.nix | 13 +++++++++++++
 pkgs/top-level/all-packages.nix    |  2 +-
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/armips/package.nix b/pkgs/by-name/ar/armips/package.nix
index c8386845b35a..047ee07e522d 100644
--- a/pkgs/by-name/ar/armips/package.nix
+++ b/pkgs/by-name/ar/armips/package.nix
@@ -16,6 +16,11 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-L+Uxww/WtvDJn1xZqoqA6Pkzq/98sy1qTxZbv6eEjbA=";
   };
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail c++11 c++17
+  '';
+
   nativeBuildInputs = [ cmake ];
 
   installPhase = ''
@@ -27,6 +32,14 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+    ./armipstests ..
+    runHook postCheck
+  '';
+
   meta = with lib; {
     homepage = "https://github.com/Kingcom/armips";
     description = "Assembler for various ARM and MIPS platforms";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 23561a2170e6..af69f7dc74dc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4937,7 +4937,7 @@ with pkgs;
   };
 
   armips = callPackage ../by-name/ar/armips/package.nix {
-    stdenv = gcc10Stdenv;
+    stdenv = clangStdenv;
   };
 
   ballerina = callPackage ../development/compilers/ballerina {
