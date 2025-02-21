From: "Gavin Zhao" <git@gzgz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages_6.rocmlir: fix build failure
Date: Fri, 21 Feb 2025 17:12:11 +0000
Message-ID: <383994.patch.c847219cf647@nixpkgs.nixlore.dev>
In-Reply-To: <383994@nixpkgs.nixlore.dev>
References: <383994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383994/commits/c847219cf647b8b197b5ad31f00a52481a0cf08b
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Gavin Zhao <git@gzgz.dev>
---
 .../development/rocm-modules/6/rocmlir/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/rocm-modules/6/rocmlir/default.nix b/pkgs/development/rocm-modules/6/rocmlir/default.nix
index b0063bf9f744..4fe3bba2bd38 100644
--- a/pkgs/development/rocm-modules/6/rocmlir/default.nix
+++ b/pkgs/development/rocm-modules/6/rocmlir/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   rocmUpdateScript,
   cmake,
   rocm-cmake,
@@ -73,6 +74,19 @@ stdenv.mkDerivation (finalAttrs: {
     ncurses
   ];
 
+  patches = [
+    (fetchpatch {
+      name = "fix-TosaToRock-missing-includes.patch";
+      url = "https://github.com/ROCm/rocMLIR/commit/80b8c94a5dd6ab832733116fe0339c1d6011ab57.patch";
+      hash = "sha256-przg1AQZTiVbVd/4wA+KlGXu/RISO5n11FBkmUFKRSA=";
+    })
+    (fetchpatch {
+      name = "fix-cmake-depedency-on-transforms.patch";
+      url = "https://github.com/ROCm/rocMLIR/commit/b85ca4855e0f0214c2fd695e493c884cf08a3472.patch";
+      hash = "sha256-m108PnwvDAN3xWko+gZMgvCNFl4LXTvC67JHXhFHeBc=";
+    })
+  ];
+
   cmakeFlags =
     [
       "-DLLVM_TARGETS_TO_BUILD=AMDGPU;${llvmNativeTarget}"
