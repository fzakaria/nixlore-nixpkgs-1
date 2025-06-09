From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] spral: add cuda support
Date: Mon, 09 Jun 2025 09:50:23 +0000
Message-ID: <415247.patch.c8dfa95484d2@nixpkgs.nixlore.dev>
In-Reply-To: <415247@nixpkgs.nixlore.dev>
References: <415247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415247/commits/c8dfa95484d218e59978c9043a762acaaf5bc907
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spral/package.nix | 25 ++++++++++++++++++++-----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sp/spral/package.nix b/pkgs/by-name/sp/spral/package.nix
index 8ee9d41c0608..cff93b83a2c5 100644
--- a/pkgs/by-name/sp/spral/package.nix
+++ b/pkgs/by-name/sp/spral/package.nix
@@ -1,4 +1,5 @@
 {
+  config,
   lib,
 
   fetchFromGitHub,
@@ -6,7 +7,10 @@
 
   nix-update-script,
 
+  enableCuda ? config.cudaSupport,
+
   # nativeBuildInputs
+  cudaPackages,
   gfortran,
   meson,
   ninja,
@@ -14,6 +18,7 @@
 
   # buildInputs
   blas,
+  hwloc,
   lapack,
   llvmPackages,
   metis,
@@ -30,15 +35,25 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-9QEcAOFB3CtGNqr8LoDaj2vP3KMONlUVooeXECtGsxc=";
   };
 
-  nativeBuildInputs = [
-    gfortran
-    meson
-    ninja
-    pkg-config
+  nativeBuildInputs =
+    [
+      gfortran
+      meson
+      ninja
+      pkg-config
+    ]
+    ++ lib.optionals enableCuda [
+      cudaPackages.cuda_nvcc
+    ];
+
+  propagatedBuildInputs = lib.optionals enableCuda [
+    cudaPackages.cuda_cudart
+    cudaPackages.libcublas
   ];
 
   buildInputs = [
     blas
+    (hwloc.override { inherit enableCuda; })
     lapack
     metis
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ llvmPackages.openmp ];
