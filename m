From: "Naufal Fikri" <naufal@naufik.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.marqo: init at 3.11.0
Date: Sun, 18 Aug 2024 05:46:42 +0000
Message-ID: <335519.patch.887a02ef6907@nixpkgs.nixlore.dev>
In-Reply-To: <335519@nixpkgs.nixlore.dev>
References: <335519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335519/commits/887a02ef6907001bcfb1aa0d5e2b2c3bc1aee7ee
X-GitHub-Login: naufik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/marqo/default.nix          | 78 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/python-modules/marqo/default.nix

diff --git a/pkgs/development/python-modules/marqo/default.nix b/pkgs/development/python-modules/marqo/default.nix
new file mode 100644
index 000000000000..eeb794c22fc4
--- /dev/null
+++ b/pkgs/development/python-modules/marqo/default.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+  requests,
+  packaging,
+  pydantic,
+  typing-extensions,
+  requests-mock,
+}:
+
+buildPythonPackage rec {
+  name = "marqo";
+  version = "3.11.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "marqo-ai";
+    repo = "py-marqo";
+    rev = "refs/tags/${version}";
+    hash = "sha256-8BcYJZ7tXkuvtQzopZO9bvLXAJQdd8MnQflVTawTaw0=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    requests-mock
+    typing-extensions
+  ];
+
+  disabledTestPaths = [
+    # Tests require network
+    "tests/v2_tests/test_tensor_search.py"
+    "tests/v2_tests/test_client.py"
+    "tests/v2_tests/test_get_settings.py"
+    "tests/v2_tests/test_tensor_search.py"
+    "tests/v2_tests/test_add_documents.py"
+    "tests/v2_tests/test_delete_documents.py"
+    "tests/v2_tests/test_demos.py"
+    "tests/v2_tests/test_custom_vector_search.py"
+    "tests/v2_tests/test_create_index.py"
+    "tests/v2_tests/test_image_chunking.py"
+    "tests/v2_tests/test_telemetry.py"
+    "tests/v2_tests/test_score_modifier_search.py"
+    "tests/v2_tests/test_model_cache_management.py"
+    "tests/v2_tests/test_embed.py"
+    "tests/v2_tests/test_index_init_logging.py"
+    "tests/v2_tests/test_marqo_cloud_instance_mapping.py"
+    "tests/v2_tests/test_index_manipulation_features.py"
+    "tests/v2_tests/test_index.py"
+    "tests/v2_tests/test_get_indexes.py"
+    "tests/v2_tests/test_hybrid_search.py"
+    "tests/v2_tests/test_logging.py"
+    "tests/v2_tests/test_recommend.py"
+  ];
+
+  dependencies = [
+    packaging
+    pydantic
+    requests
+
+  ];
+
+  pythonRemoveDeps = [ "urllib3" ];
+
+  pythonImportsCheck = [ "marqo" ];
+
+  meta = with lib; {
+    description = "Unified embedding generation and search engine";
+    homepage = "https://marqo.ai";
+    changelog = "https://github.com/marqo-ai/py-marqo/releases/tag/${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ naufik ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ada9268c90d1..b91ee46f5fa1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8108,6 +8108,8 @@ self: super: with self; {
 
   markups = callPackage ../development/python-modules/markups { };
 
+  marqo = callPackage ../development/python-modules/marqo { };
+
   marshmallow = callPackage ../development/python-modules/marshmallow { };
 
   marshmallow-dataclass = callPackage ../development/python-modules/marshmallow-dataclass { };
