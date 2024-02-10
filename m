From: "Indy Ray" <arelius@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/33] rocmPackages: remove gcc12Stdenv usage, move rocgdb to rocmClangStdenv
Date: Sat, 10 Feb 2024 19:14:11 +0000
Message-ID: <287846.patch.44b03bd350a0@nixpkgs.nixlore.dev>
In-Reply-To: <287846@nixpkgs.nixlore.dev>
References: <287846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287846/commits/44b03bd350a08a8307ab05bdd4c139399d2d3247
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other packages use the default stdenv now.
---
 pkgs/development/rocm-modules/6/default.nix | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/default.nix b/pkgs/development/rocm-modules/6/default.nix
index 6066dbe42223..551560cadee1 100644
--- a/pkgs/development/rocm-modules/6/default.nix
+++ b/pkgs/development/rocm-modules/6/default.nix
@@ -1,4 +1,4 @@
-{ gcc12Stdenv # FIXME: Try removing this with a new ROCm release https://github.com/NixOS/nixpkgs/issues/271943
+{ stdenv
 , callPackage
 , recurseIntoAttrs
 , symlinkJoin
@@ -73,12 +73,11 @@ in rec {
 
   # Broken, too many errors
   rdc = callPackage ./rdc {
-    inherit rocmUpdateScript rocm-smi rocm-runtime;
-    stdenv = gcc12Stdenv;
+    inherit rocmUpdateScript rocm-smi rocm-runtime stdenv;
     # stdenv = llvm.rocmClangStdenv;
   };
 
-  rocm-docs-core = python3Packages.callPackage ./rocm-docs-core { stdenv = gcc12Stdenv; };
+  rocm-docs-core = python3Packages.callPackage ./rocm-docs-core { inherit stdenv; };
 
   hip-common = callPackage ./hip-common {
     inherit rocmUpdateScript;
@@ -106,22 +105,19 @@ in rec {
 
   # Needs GCC
   rocprofiler = callPackage ./rocprofiler {
-    inherit rocmUpdateScript clr rocm-core rocm-thunk rocm-device-libs roctracer rocdbgapi rocm-smi hsa-amd-aqlprofile-bin;
+    inherit rocmUpdateScript clr rocm-core rocm-thunk rocm-device-libs roctracer rocdbgapi rocm-smi hsa-amd-aqlprofile-bin stdenv;
     inherit (llvm) clang;
-    stdenv = gcc12Stdenv;
   };
 
   # Needs GCC
   roctracer = callPackage ./roctracer {
-    inherit rocmUpdateScript rocm-device-libs rocm-runtime clr;
-    stdenv = gcc12Stdenv;
+    inherit rocmUpdateScript rocm-device-libs rocm-runtime clr stdenv;
   };
 
-  # Needs GCC
   rocgdb = callPackage ./rocgdb {
     inherit rocmUpdateScript;
     elfutils = elfutils.override { enableDebuginfod = true; };
-    stdenv = gcc12Stdenv;
+    stdenv = llvm.rocmClangStdenv;
   };
 
   rocdbgapi = callPackage ./rocdbgapi {
