From: "Dominic Chambers" <dominic.chambers@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Compile in support for all current ROCm cards
Date: Sun, 31 Dec 2023 22:49:07 +0000
Message-ID: <277981.patch.967d7087112d@nixpkgs.nixlore.dev>
In-Reply-To: <277981@nixpkgs.nixlore.dev>
References: <277981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277981/commits/967d7087112d8a7a64173e66ad631d8fd0331f9a
X-GitHub-Login: dchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llama-cpp/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index ee23810c3547..db60906cf42a 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -105,6 +105,12 @@ stdenv.mkDerivation (finalAttrs: {
     "-DCMAKE_C_COMPILER=hipcc"
     "-DCMAKE_CXX_COMPILER=hipcc"
     "-DCMAKE_POSITION_INDEPENDENT_CODE=ON"
+
+    # Build all targets supported by rocBLAS. When updating search for TARGET_LIST_ROCM
+    # in https://github.com/ROCmSoftwarePlatform/rocBLAS/blob/develop/CMakeLists.txt
+    # and select the line that matches the current nixpkgs version of rocBLAS.
+    # Should likely use `rocmPackages.clr.gpuTargets`.
+    "-DAMDGPU_TARGETS=gfx803;gfx900;gfx906:xnack-;gfx908:xnack-;gfx90a:xnack+;gfx90a:xnack-;gfx940;gfx941;gfx942;gfx1010;gfx1012;gfx1030;gfx1100;gfx1101;gfx1102"
   ]
   ++ lib.optionals openclSupport [
     "-DLLAMA_CLBLAST=ON"
