From: "Gavin Zhao" <git@gzgz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/28] rocmPackages_6.composable_kernel: always build gfx90a to enable device_mha_operations
Date: Sat, 22 Feb 2025 05:55:58 +0000
Message-ID: <384159.patch.37a1a86e34f9@nixpkgs.nixlore.dev>
In-Reply-To: <384159@nixpkgs.nixlore.dev>
References: <384159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384159/commits/37a1a86e34f954af534f31a7aa393a79306d8e98
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`device_mha_operations` are not built in composable_kernel if the requested
GPU targets is not one of `gfx90a`, `gfx94*`, or `gfx95*` according to
[this line](https://github.com/ROCm/composable_kernel/blob/6b6fcd370bb2e5572422a1ca71d261df02b6263e/library/src/tensor_operation_instance/gpu/CMakeLists.txt#L371),
but MIOpen always wants `device_mha_operations`.

To remedy this, just always add `gfx90a` to `gpuTargets`.

Signed-off-by: Gavin Zhao <git@gzgz.dev>
---
 .../6/composable_kernel/default.nix           | 30 ++++++++++++-------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/composable_kernel/default.nix b/pkgs/development/rocm-modules/6/composable_kernel/default.nix
index 5c2334651041..2280846e8896 100644
--- a/pkgs/development/rocm-modules/6/composable_kernel/default.nix
+++ b/pkgs/development/rocm-modules/6/composable_kernel/default.nix
@@ -19,17 +19,25 @@
   # FIXME: This arch list needs to grow, had build issues and will need to test
   # but testing is very slow
   gpuTargets ? (
-    clr.localGpuTargets or [
-      "gfx900"
-      "gfx906"
-      "gfx908"
-      "gfx90a"
-      "gfx942"
-      "gfx1030"
-      "gfx1100"
-      "gfx1101"
-      "gfx1102"
-    ]
+    lib.unique (
+      (clr.localGpuTargets or [
+        "gfx900"
+        "gfx906"
+        "gfx908"
+        "gfx90a"
+        "gfx942"
+        "gfx1030"
+        "gfx1100"
+        "gfx1101"
+        "gfx1102"
+      ]) ++ [
+        # MIOpen requires device_mha_operations in its find_package call,
+        # but device_mha_operations is only built if the gpu targets contain any
+        # one of gfx90a, gfx94*, and gfx95*
+        # https://github.com/ROCm/composable_kernel/blob/a9894ecbe3e8c6a889a927a5ec7acf92a2468521/library/src/tensor_operation_instance/gpu/CMakeLists.txt#L310
+        "gfx90a"
+      ]
+    )
   ),
 }:
 
