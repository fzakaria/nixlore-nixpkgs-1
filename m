From: "Alexander Bantyev" <balsoft@balsoft.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibc: add comments describing the patches
Date: Tue, 01 Jul 2025 12:59:21 +0000
Message-ID: <421492.patch.22e563fc3dfa@nixpkgs.nixlore.dev>
In-Reply-To: <421492@nixpkgs.nixlore.dev>
References: <421492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421492/commits/22e563fc3dfaae5dc4e2d66ea7c1e674182a873f
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This simply adds some comments describing previously undocumented
patches.
---
 pkgs/development/libraries/glibc/common.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index 18e7d84477f7..e4b9d66f7dd0 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -124,10 +124,16 @@ stdenv.mkDerivation (
           isAarch64 = stdenv.buildPlatform.isAarch64 || stdenv.hostPlatform.isAarch64;
           isLinux = stdenv.buildPlatform.isLinux || stdenv.hostPlatform.isLinux;
         in
+        # Remove certain defines when __CUDACC__ is defined (i.e. we're building with a CUDA compiler)
         lib.optional (isAarch64 && isLinux) ./0001-aarch64-math-vector.h-add-NVCC-include-guard.patch
       )
+      # Modify certain defines to be compatible with musl
       ++ lib.optional stdenv.hostPlatform.isMusl ./fix-rpc-types-musl-conflicts.patch
+      # Enable cross-compilation of glibc on Darwin (build=Darwin, host=Linux)
       ++ lib.optional stdenv.buildPlatform.isDarwin ./darwin-cross-build.patch
+      # Reverts this patch: https://sourceware.org/git/?p=glibc.git;a=commit;h=55d63e731253de82e96ed4ddca2e294076cd0bc5
+      # This revert enables [CET] (Control-flow Enforcement Technology) by default
+      # [CET]: https://en.wikipedia.org/wiki/Control-flow_integrity#Intel_Control-flow_Enforcement_Technology
       ++ lib.optional enableCETRuntimeDefault ./2.39-revert-cet-default-disable.patch;
 
     postPatch =
