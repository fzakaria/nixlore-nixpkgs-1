From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frawk: disable llvm support
Date: Thu, 13 Feb 2025 21:59:12 +0000
Message-ID: <381871.patch.715c5298f536@nixpkgs.nixlore.dev>
In-Reply-To: <381871@nixpkgs.nixlore.dev>
References: <381871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381871/commits/715c5298f5367c96562b5e06e1f5a4329d01a4a8
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frawk/package.nix | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/fr/frawk/package.nix b/pkgs/by-name/fr/frawk/package.nix
index 6e81d990cd9c..4c5870fe2690 100644
--- a/pkgs/by-name/fr/frawk/package.nix
+++ b/pkgs/by-name/fr/frawk/package.nix
@@ -5,10 +5,16 @@
   libxml2,
   ncurses,
   zlib,
-  features ? [ "default" ],
-  llvmPackages_12,
+  features ? [
+    "use_jemalloc"
+    "allow_avx2"
+    "unstable"
+  ],
 }:
-
+# Don't allow LLVM support until https://github.com/ezrosent/frawk/issues/115 is resolved.
+assert lib.assertMsg (
+  !(lib.elem "default" features || lib.elem "llvm_backend" features)
+) "LLVM support has been dropped due to LLVM 12 EOL.";
 rustPlatform.buildRustPackage rec {
   pname = "frawk";
   version = "0.4.8";
@@ -30,13 +36,9 @@ rustPlatform.buildRustPackage rec {
   buildNoDefaultFeatures = true;
   buildFeatures = features;
 
-  preBuild =
-    lib.optionalString (lib.elem "default" features || lib.elem "llvm_backend" features) ''
-      export LLVM_SYS_120_PREFIX=${llvmPackages_12.llvm.dev}
-    ''
-    + lib.optionalString (lib.elem "default" features || lib.elem "unstable" features) ''
-      export RUSTC_BOOTSTRAP=1
-    '';
+  preBuild = lib.optionalString (lib.elem "default" features || lib.elem "unstable" features) ''
+    export RUSTC_BOOTSTRAP=1
+  '';
 
   # depends on cpu instructions that may not be available on builders
   doCheck = false;
