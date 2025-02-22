From: "Gavin Zhao" <git@gzgz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/28] rocmPackages_6.hipblaslt: respect NIX_BUILD_CORES in tensilelite
Date: Sat, 22 Feb 2025 05:55:51 +0000
Message-ID: <384159.patch.6ca8bdb4ec78@nixpkgs.nixlore.dev>
In-Reply-To: <384159@nixpkgs.nixlore.dev>
References: <384159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384159/commits/6ca8bdb4ec78a3c4c269e3560b571fa56a6cf654
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Gavin Zhao <git@gzgz.dev>
---
 pkgs/development/rocm-modules/6/hipblaslt/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/rocm-modules/6/hipblaslt/default.nix b/pkgs/development/rocm-modules/6/hipblaslt/default.nix
index 417c1a75d84e..ea22111f23f0 100644
--- a/pkgs/development/rocm-modules/6/hipblaslt/default.nix
+++ b/pkgs/development/rocm-modules/6/hipblaslt/default.nix
@@ -110,6 +110,8 @@ stdenv.mkDerivation (
         --replace-fail "virtualenv_install(\''${Tensile_TEST_LOCAL_PATH})" "" \
         --replace-fail "virtualenv_install(\''${CMAKE_SOURCE_DIR}/tensilelite)" "" \
         --replace-fail 'find_package(Tensile 4.33.0 EXACT REQUIRED HIP LLVM OpenMP PATHS "''${INSTALLED_TENSILE_PATH}")' "find_package(Tensile)"
+      substituteInPlace CMakeLists.txt \
+        --replace-fail 'Tensile_CPU_THREADS ""' 'Tensile_CPU_THREADS "$ENV{NIX_BUILD_CORES}"'
       if [ -f library/src/amd_detail/rocblaslt/src/kernels/compile_code_object.sh ]; then
         substituteInPlace library/src/amd_detail/rocblaslt/src/kernels/compile_code_object.sh \
           --replace-fail '${"\${rocm_path}"}/bin/' ""
