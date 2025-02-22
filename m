From: "Gavin Zhao" <git@gzgz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/28] rocmPackages_6.rocsolver: fix build with new HIP compiler
Date: Sat, 22 Feb 2025 05:56:04 +0000
Message-ID: <384159.patch.adebc12d24c2@nixpkgs.nixlore.dev>
In-Reply-To: <384159@nixpkgs.nixlore.dev>
References: <384159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384159/commits/adebc12d24c272550c775c716eb3cf444d882f72
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Gavin Zhao <git@gzgz.dev>
---
 pkgs/development/rocm-modules/6/rocsolver/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/rocm-modules/6/rocsolver/default.nix b/pkgs/development/rocm-modules/6/rocsolver/default.nix
index f9126fd188be..6a99cfbd36e8 100644
--- a/pkgs/development/rocm-modules/6/rocsolver/default.nix
+++ b/pkgs/development/rocm-modules/6/rocsolver/default.nix
@@ -86,10 +86,13 @@ stdenv.mkDerivation (finalAttrs: {
     export NIX_BUILD_CORES=$((1 + NIX_BUILD_CORES/10))
     makeFlagsArray+=("-l$(nproc)")
   '';
+
+  hardeningDisable = [ "zerocallusedregs" "stackprotector" ];
+
   cmakeFlags =
     [
+      (lib.cmakeFeature "CMAKE_CXX_COMPILER" "${clr.hipClangPath}/clang++")
       "-DHIP_CLANG_NUM_PARALLEL_JOBS=10"
-      "-DCMAKE_BUILD_TYPE=Release"
       "-DCMAKE_VERBOSE_MAKEFILE=ON"
       # Manually define CMAKE_INSTALL_<DIR>
       # See: https://github.com/NixOS/nixpkgs/pull/197838
