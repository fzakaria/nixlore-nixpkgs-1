From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.pylance: skip failing tests on darwin
Date: Sat, 14 Sep 2024 15:52:09 +0000
Message-ID: <341866.patch.55f62508e975@nixpkgs.nixlore.dev>
In-Reply-To: <341866@nixpkgs.nixlore.dev>
References: <341866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341866/commits/55f62508e975d2603a7f5cd8b144972ef8e10345
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylance/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/pylance/default.nix b/pkgs/development/python-modules/pylance/default.nix
index 4a05d6c40eed..9da8ad14dfab 100644
--- a/pkgs/development/python-modules/pylance/default.nix
+++ b/pkgs/development/python-modules/pylance/default.nix
@@ -100,6 +100,17 @@ buildPythonPackage rec {
     cd python/python/tests
   '';
 
+  disabledTests = lib.optionals stdenv.isDarwin [
+    # AttributeError: module 'torch.distributed' has no attribute 'is_initialized'
+    "test_convert_int_tensors"
+    "test_ground_truth"
+    "test_index_cast_centroids"
+    "test_index_with_no_centroid_movement"
+    "test_iter_filter"
+    "test_iter_over_dataset_fixed_shape_tensor"
+    "test_iter_over_dataset_fixed_size_lists"
+  ];
+
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--generate-lockfile"
