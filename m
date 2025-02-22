From: "Gavin Zhao" <git@gzgz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/28] rocmPackages_6.hipblas: propagate hipblas-common
Date: Sat, 22 Feb 2025 05:55:52 +0000
Message-ID: <384159.patch.9d955e8fb2e7@nixpkgs.nixlore.dev>
In-Reply-To: <384159@nixpkgs.nixlore.dev>
References: <384159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384159/commits/9d955e8fb2e7183ef80aa9d31eaabcb1f954252d
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Gavin Zhao <git@gzgz.dev>
---
 pkgs/development/rocm-modules/6/hipblas/default.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/rocm-modules/6/hipblas/default.nix b/pkgs/development/rocm-modules/6/hipblas/default.nix
index 809093b428d6..128d019f287d 100644
--- a/pkgs/development/rocm-modules/6/hipblas/default.nix
+++ b/pkgs/development/rocm-modules/6/hipblas/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   rocmUpdateScript,
   cmake,
   rocm-cmake,
@@ -47,6 +48,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Rz1KAhBUbvErHTF2PM1AkVhqo4OHldfSNMSpp5Tx9yk=";
   };
 
+  patches = [
+    # https://github.com/ROCm/hipBLAS/pull/952
+    (fetchpatch {
+      name = "transitively-depend-hipblas-common.patch";
+      url = "https://github.com/ROCm/hipBLAS/commit/54220fdaebf0fb4fd0921ee9e418ace5b143ec8f.patch";
+      hash = "sha256-MFEhv8Bkrd2zD0FFIDg9oJzO7ztdyMAF+R9oYA0rmwQ=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace library/CMakeLists.txt \
       --replace-fail "find_package(Git REQUIRED)" ""
@@ -63,6 +73,8 @@ stdenv.mkDerivation (finalAttrs: {
     '')
   ];
 
+  propagatedBuildInputs = [ hipblas-common ];
+
   buildInputs =
     [
       rocblas
@@ -70,7 +82,6 @@ stdenv.mkDerivation (finalAttrs: {
       rocsparse
       rocsolver
       # hipblaslt
-      hipblas-common
     ]
     ++ lib.optionals buildTests [
       gtest
