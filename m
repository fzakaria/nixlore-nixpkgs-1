From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3.pkgs.pylance: disable tests that are incompatible with duckdb 1.1.1
Date: Wed, 11 Sep 2024 09:47:45 +0000
Message-ID: <341169.patch.df3c93ce731e@nixpkgs.nixlore.dev>
In-Reply-To: <341169@nixpkgs.nixlore.dev>
References: <341169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341169/commits/df3c93ce731e3aa3a1af1c5f3223d400d4da5688
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pylance/default.nix        | 25 +++++++++++--------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pylance/default.nix b/pkgs/development/python-modules/pylance/default.nix
index ff66678e664a..1563bcf88dd4 100644
--- a/pkgs/development/python-modules/pylance/default.nix
+++ b/pkgs/development/python-modules/pylance/default.nix
@@ -100,16 +100,21 @@ buildPythonPackage rec {
     cd python/python/tests
   '';
 
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
-    # AttributeError: module 'torch.distributed' has no attribute 'is_initialized'
-    "test_convert_int_tensors"
-    "test_ground_truth"
-    "test_index_cast_centroids"
-    "test_index_with_no_centroid_movement"
-    "test_iter_filter"
-    "test_iter_over_dataset_fixed_shape_tensor"
-    "test_iter_over_dataset_fixed_size_lists"
-  ];
+  disabledTests =
+    lib.optionals stdenv.hostPlatform.isDarwin [
+      # AttributeError: module 'torch.distributed' has no attribute 'is_initialized'
+      "test_convert_int_tensors"
+      "test_ground_truth"
+      "test_index_cast_centroids"
+      "test_index_with_no_centroid_movement"
+      "test_iter_filter"
+      "test_iter_over_dataset_fixed_shape_tensor"
+      "test_iter_over_dataset_fixed_size_lists"
+    ]
+    ++ [
+      # incompatible with duckdb 1.1.1
+      "test_duckdb_pushdown_extension_types"
+    ];
 
   passthru.updateScript = nix-update-script {
     extraArgs = [
