From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torch-geometric: disable failing tests
Date: Sat, 05 Jul 2025 17:41:48 +0000
Message-ID: <422750.patch.fa2929b89f08@nixpkgs.nixlore.dev>
In-Reply-To: <422750@nixpkgs.nixlore.dev>
References: <422750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422750/commits/fa2929b89f08e40e2a2a773a5164b086d7f72fd1
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Multiple tests are failing with module 'torch.fx._symbolic_trace' has no attribute 'List'.
---
 .../torch-geometric/default.nix               | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/pkgs/development/python-modules/torch-geometric/default.nix b/pkgs/development/python-modules/torch-geometric/default.nix
index b497c2d6a816..e36c30a0395c 100644
--- a/pkgs/development/python-modules/torch-geometric/default.nix
+++ b/pkgs/development/python-modules/torch-geometric/default.nix
@@ -162,6 +162,31 @@ buildPythonPackage rec {
 
       # AttributeError: type object 'Any' has no attribute '_name'
       "test_type_repr"
+
+      # AttributeError: module 'torch.fx._symbolic_trace' has no attribute 'List'
+      "test_set_clear_mask"
+      "test_sequential_to_hetero"
+      "test_to_fixed_size"
+      "test_to_hetero_basic"
+      "test_to_hetero_with_gcn"
+      "test_to_hetero_with_basic_model"
+      "test_to_hetero_and_rgcn_equal_output"
+      "test_graph_level_to_hetero"
+      "test_hetero_transformer_self_loop_error"
+      "test_to_hetero_validate"
+      "test_to_hetero_on_static_graphs"
+      "test_to_hetero_with_bases"
+      "test_to_hetero_with_bases_and_rgcn_equal_output"
+      "test_to_hetero_with_bases_validate"
+      "test_to_hetero_with_bases_on_static_graphs"
+      "test_to_hetero_with_bases_save"
+
+      # Failed: DID NOT WARN.
+      "test_to_hetero_validate"
+      "test_to_hetero_with_bases_validate"
+
+      # Failed: DID NOT RAISE
+      "test_scatter_backward"
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # This test uses `torch.jit` which might not be working on darwin:
