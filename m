From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netgen: modify search path for ngsolve tcl script
Date: Tue, 12 Nov 2024 14:43:57 +0000
Message-ID: <355449.patch.c84fc5d9e38a@nixpkgs.nixlore.dev>
In-Reply-To: <355449@nixpkgs.nixlore.dev>
References: <355449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355449/commits/c84fc5d9e38a5161dca372d99a1c5b1577098314
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netgen/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/netgen/package.nix b/pkgs/by-name/ne/netgen/package.nix
index d034a54c7fdb..5a7e39b5cb36 100644
--- a/pkgs/by-name/ne/netgen/package.nix
+++ b/pkgs/by-name/ne/netgen/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   fetchpatch2,
-  makeWrapper,
   cmake,
   python3Packages,
   mpi,
@@ -80,12 +79,12 @@ stdenv.mkDerivation (finalAttrs: {
                      ''\'''${CMAKE_INSTALL_PREFIX}/''${NG_INSTALL_DIR_PYTHON}:$ENV{PYTHONPATH}'
 
     substituteInPlace ng/ng.tcl ng/onetcl.cpp \
-      --replace-fail "libnggui" "$out/lib/libnggui"
+      --replace-fail "libnggui" "$out/lib/libnggui" \
+      --replace-fail "{dir}/ngsolve.tcl" "{dir}/../libexec/ngsolve.tcl"
   '';
 
   nativeBuildInputs = [
     cmake
-    makeWrapper
     python3Packages.pybind11-stubgen
   ];
 
@@ -139,9 +138,12 @@ stdenv.mkDerivation (finalAttrs: {
     python3Packages.pytest
     python3Packages.pytest-check
     python3Packages.pytest-mpi
+    python3Packages.pythonImportsCheckHook
     mpiCheckPhaseHook
   ];
 
+  pythonImportsCheck = [ "netgen" ];
+
   passthru = {
     inherit avxSupport avx2Support avx512Support;
   };
