From: "Indy Ray" <arelius@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/20] rocmPackages: Fixes for ROCm 6 rocm-runtime and clr
Date: Fri, 16 Feb 2024 02:05:52 +0000
Message-ID: <289187.patch.7fbe125daa16@nixpkgs.nixlore.dev>
In-Reply-To: <289187@nixpkgs.nixlore.dev>
References: <289187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289187/commits/7fbe125daa16480e55030de4238fd50a7300e700
X-GitHub-Login: ScatteredRay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New files need to have patched shebangs.

Output structure of rocm-runtime changed, removing fixup script.
---
 pkgs/development/rocm-modules/6/clr/default.nix          | 1 +
 pkgs/development/rocm-modules/6/rocm-runtime/default.nix | 7 ++-----
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/clr/default.nix b/pkgs/development/rocm-modules/6/clr/default.nix
index 74683583c231..5590d1c9ee21 100644
--- a/pkgs/development/rocm-modules/6/clr/default.nix
+++ b/pkgs/development/rocm-modules/6/clr/default.nix
@@ -89,6 +89,7 @@ in stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
+    patchShebangs hipamd/*.sh
     patchShebangs hipamd/src
 
     # We're not on Windows so these are never installed to hipcc...
diff --git a/pkgs/development/rocm-modules/6/rocm-runtime/default.nix b/pkgs/development/rocm-modules/6/rocm-runtime/default.nix
index 4be0be91b594..cd06b4a019e6 100644
--- a/pkgs/development/rocm-modules/6/rocm-runtime/default.nix
+++ b/pkgs/development/rocm-modules/6/rocm-runtime/default.nix
@@ -45,6 +45,8 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     patchShebangs image/blit_src/create_hsaco_ascii_file.sh
     patchShebangs core/runtime/trap_handler/create_trap_handler_header.sh
+    patchShebangs image/blit_src/create_hsaco_ascii_file.sh
+    patchShebangs core/runtime/blit_shaders/create_blit_shader_header.sh
 
     substituteInPlace CMakeLists.txt \
       --replace 'hsa/include/hsa' 'include/hsa'
@@ -56,11 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
       --replace '-mcode-object-version=4' '-mcode-object-version=5'
   '';
 
-  fixupPhase = ''
-    rm -rf $out/hsa/*
-    ln -s $out/{include,lib} $out/hsa
-  '';
-
   passthru.updateScript = rocmUpdateScript {
     name = finalAttrs.pname;
     owner = finalAttrs.src.owner;
