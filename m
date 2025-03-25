From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python312Packages.smolagents: fix on darwin
Date: Tue, 25 Mar 2025 09:34:50 +0000
Message-ID: <393024.patch.3a68fa208dcc@nixpkgs.nixlore.dev>
In-Reply-To: <393024@nixpkgs.nixlore.dev>
References: <393024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393024/commits/3a68fa208dcc7c31521d4c22a94dc6175a268ebd
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/smolagents/default.nix       | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/smolagents/default.nix b/pkgs/development/python-modules/smolagents/default.nix
index 56bc9f39d327..b26a14f557c4 100644
--- a/pkgs/development/python-modules/smolagents/default.nix
+++ b/pkgs/development/python-modules/smolagents/default.nix
@@ -20,7 +20,6 @@
   pytest-datadir,
   pytestCheckHook,
   python-dotenv,
-  rank-bm25,
   requests,
   rich,
   setuptools,
@@ -127,8 +126,24 @@ buildPythonPackage rec {
     ++ lib.optionals stdenv.isDarwin [
       # Missing dependencies
       "test_get_mlx"
+
+      # Fatal Python error: Aborted
+      # thread '<unnamed>' panicked, Attempted to create a NULL object.
+      # duckduckgo_search/duckduckgo_search.py", line 83 in __init__
+      "TestDuckDuckGoSearchTool"
+      "test_init_agent_with_different_toolsets"
+      "test_multiagents_save"
+      "test_new_instance"
     ];
 
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+    # No module named 'torch._C._distributed_c10d'; 'torch._C' is not a package
+    "tests/test_final_answer.py"
+    "tests/test_types.py"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Barebones library for agents";
     homepage = "https://github.com/huggingface/smolagents";
