From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] mumps: add some checks
Date: Sat, 26 Oct 2024 15:56:30 +0000
Message-ID: <351476.patch.8f2c8168e749@nixpkgs.nixlore.dev>
In-Reply-To: <351476@nixpkgs.nixlore.dev>
References: <351476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351476/commits/8f2c8168e749eb599e80224ac2c89e2ba5e10913
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mumps/package.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/by-name/mu/mumps/package.nix b/pkgs/by-name/mu/mumps/package.nix
index 7c70fef7ad79..7ed502b0fd32 100644
--- a/pkgs/by-name/mu/mumps/package.nix
+++ b/pkgs/by-name/mu/mumps/package.nix
@@ -112,6 +112,27 @@ stdenv.mkDerivation (finalAttrs: {
         $out/lib/libpord.dylib
   '';
 
+  doInstallCheck = true;
+  installCheckPhase =
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      export DYLD_LIBRARY_PATH=$out/lib
+    ''
+    + ''
+      cd examples
+      make all
+      ./ssimpletest <input_simpletest_real
+      ./dsimpletest <input_simpletest_real
+      ./csimpletest <input_simpletest_cmplx
+      ./zsimpletest <input_simpletest_cmplx
+      ./c_example
+      ./multiple_arithmetics_example
+      ./ssimpletest_save_restore <input_simpletest_real
+      ./dsimpletest_save_restore <input_simpletest_real
+      ./csimpletest_save_restore <input_simpletest_cmplx
+      ./zsimpletest_save_restore <input_simpletest_cmplx
+      ./c_example_save_restore
+    '';
+
   meta = {
     description = "MUltifrontal Massively Parallel sparse direct Solver";
     homepage = "http://mumps-solver.org/";
