From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] checkov: migrate to pkgs/by-name
Date: Thu, 13 Feb 2025 23:27:17 +0000
Message-ID: <381898.patch.ca827ed60af8@nixpkgs.nixlore.dev>
In-Reply-To: <381898@nixpkgs.nixlore.dev>
References: <381898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381898/commits/ca827ed60af88293382bd09bbc0e13f994311fe7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ch/checkov/flake8-compat-5.x.patch        |  25 +++
 pkgs/by-name/ch/checkov/package.nix           | 175 +++++++++++++++++
 .../tools/analysis/checkov/default.nix        | 177 ------------------
 .../analysis/checkov/flake8-compat-5.x.patch  |  25 ---
 pkgs/top-level/all-packages.nix               |   2 -
 5 files changed, 200 insertions(+), 204 deletions(-)
 create mode 100644 pkgs/by-name/ch/checkov/flake8-compat-5.x.patch
 create mode 100644 pkgs/by-name/ch/checkov/package.nix
 delete mode 100644 pkgs/development/tools/analysis/checkov/default.nix
 delete mode 100644 pkgs/development/tools/analysis/checkov/flake8-compat-5.x.patch

diff --git a/pkgs/by-name/ch/checkov/flake8-compat-5.x.patch b/pkgs/by-name/ch/checkov/flake8-compat-5.x.patch
new file mode 100644
index 000000000000..9bb019292536
--- /dev/null
+++ b/pkgs/by-name/ch/checkov/flake8-compat-5.x.patch
@@ -0,0 +1,25 @@
+diff --git a/flake8_plugins/flake8_class_attributes_plugin/tests/conftest.py b/flake8_plugins/flake8_class_attributes_plugin/tests/conftest.py
+index 1ad762aed..c91078dcf 100644
+--- a/flake8_plugins/flake8_class_attributes_plugin/tests/conftest.py
++++ b/flake8_plugins/flake8_class_attributes_plugin/tests/conftest.py
+@@ -1,6 +1,7 @@
+ import ast
+ import os
+ 
++import flake8
+ from flake8.options.manager import OptionManager
+ 
+ from flake8_plugins.flake8_class_attributes_plugin.flake8_class_attributes.checker import ClassAttributesChecker
+@@ -17,7 +18,11 @@ def run_validator_for_test_file(filename, max_annotations_complexity=None,
+         raw_content = file_handler.read()
+     tree = ast.parse(raw_content)
+ 
+-    options = OptionManager('flake8_class_attributes_order', '0.1.3')
++    options = OptionManager(
++        version=flake8.__version__,
++        plugin_versions='flake8_class_attributes_order: 0.1.3',
++        parents=[],
++        )
+     options.use_class_attributes_order_strict_mode = strict_mode
+     options.class_attributes_order = attributes_order
+     ClassAttributesChecker.parse_options(options)
diff --git a/pkgs/by-name/ch/checkov/package.nix b/pkgs/by-name/ch/checkov/package.nix
new file mode 100644
index 000000000000..07da280fe860
--- /dev/null
+++ b/pkgs/by-name/ch/checkov/package.nix
@@ -0,0 +1,175 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "checkov";
+  version = "3.2.370";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bridgecrewio";
+    repo = "checkov";
+    tag = version;
+    hash = "sha256-IaE2Mg8Fk1Xb3ujPRHTY1N4ev75qM8Kj5o7IPtKuNsk=";
+  };
+
+  pythonRelaxDeps = [
+    "bc-detect-secrets"
+    "bc-python-hcl2"
+    "boto3"
+    "botocore"
+    "cloudsplaining"
+    "cyclonedx-python-lib"
+    "dpath"
+    "igraph"
+    "importlib-metadata"
+    "license-expression"
+    "networkx"
+    "openai"
+    "packageurl-python"
+    "packaging"
+    "pycep-parser"
+    "rustworkx"
+    "schema"
+    "termcolor"
+    "urllib3"
+  ];
+
+  pythonRemoveDeps = [
+    # pythonRelaxDeps doesn't work with that one
+    "pycep-parser"
+  ];
+
+  build-system = with python3.pkgs; [ setuptools-scm ];
+
+  dependencies = with python3.pkgs; [
+    aiodns
+    aiohttp
+    aiomultiprocess
+    argcomplete
+    bc-detect-secrets
+    bc-jsonpath-ng
+    bc-python-hcl2
+    boto3
+    cachetools
+    charset-normalizer
+    cloudsplaining
+    colorama
+    configargparse
+    cyclonedx-python-lib
+    docker
+    dockerfile-parse
+    dpath
+    flake8
+    gitpython
+    igraph
+    jmespath
+    jsonschema
+    junit-xml
+    license-expression
+    networkx
+    openai
+    packaging
+    policyuniverse
+    prettytable
+    pycep-parser
+    pyyaml
+    pydantic
+    rustworkx
+    semantic-version
+    spdx-tools
+    tabulate
+    termcolor
+    tqdm
+    typing-extensions
+    update-checker
+  ];
+
+  nativeCheckInputs = with python3.pkgs; [
+    aioresponses
+    distutils
+    mock
+    pytest-asyncio
+    pytest-mock
+    pytest-xdist
+    pytestCheckHook
+    responses
+  ];
+
+  preCheck = ''
+    export HOME=$(mktemp -d);
+  '';
+
+  disabledTests = [
+    # No API key available
+    "api_key"
+    # Requires network access
+    "TestSarifReport"
+    "test_skip_mapping_default"
+    # Flake8 test
+    "test_file_with_class"
+    "test_dataclass_skip"
+    "test_typing_class_skip"
+    # Tests are comparing console output
+    "cli"
+    "console"
+    # Assertion error
+    "test_runner"
+    "test_same_resources_in_report_and_coordinator"
+    # AssertionError: assert ['<?xml versi...
+    "test_get_cyclonedx_report"
+    # Test fails on Hydra
+    "test_sast_js_filtered_files_by_ts"
+    # Timing sensitive
+    "test_non_multiline_pair_time_limit_creating_report"
+  ];
+
+  disabledTestPaths = [
+    # Tests are pulling from external sources
+    # https://github.com/bridgecrewio/checkov/blob/f03a4204d291cf47e3753a02a9b8c8d805bbd1be/.github/workflows/build.yml
+    "integration_tests/"
+    "tests/ansible/"
+    "tests/arm/"
+    "tests/bicep/"
+    "tests/cloudformation/"
+    "tests/common/"
+    "tests/dockerfile/"
+    "tests/generic_json/"
+    "tests/generic_yaml/"
+    "tests/github_actions/"
+    "tests/github/"
+    "tests/kubernetes/"
+    "tests/sca_package_2"
+    "tests/terraform/"
+    "cdk_integration_tests/"
+    "sast_integration_tests"
+    # Performance tests have no value for us
+    "performance_tests/test_checkov_performance.py"
+    # No Helm
+    "dogfood_tests/test_checkov_dogfood.py"
+  ];
+
+  pythonImportsCheck = [ "checkov" ];
+
+  postInstall = ''
+    chmod +x $out/bin/checkov
+  '';
+
+  meta = with lib; {
+    description = "Static code analysis tool for infrastructure-as-code";
+    homepage = "https://github.com/bridgecrewio/checkov";
+    changelog = "https://github.com/bridgecrewio/checkov/releases/tag/${version}";
+    longDescription = ''
+      Prevent cloud misconfigurations during build-time for Terraform, Cloudformation,
+      Kubernetes, Serverless framework and other infrastructure-as-code-languages.
+    '';
+    license = licenses.asl20;
+    maintainers = with maintainers; [
+      anhdle14
+      fab
+    ];
+  };
+}
diff --git a/pkgs/development/tools/analysis/checkov/default.nix b/pkgs/development/tools/analysis/checkov/default.nix
deleted file mode 100644
index f25ce7248c60..000000000000
--- a/pkgs/development/tools/analysis/checkov/default.nix
+++ /dev/null
@@ -1,177 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "checkov";
-  version = "3.2.364";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "bridgecrewio";
-    repo = "checkov";
-    tag = version;
-    hash = "sha256-ZmvIICAnC9RDizKl06aOD1LNEAo8WG7E1ZZB3Rero+c=";
-  };
-
-  patches = [ ./flake8-compat-5.x.patch ];
-
-  pythonRelaxDeps = [
-    "bc-detect-secrets"
-    "bc-python-hcl2"
-    "boto3"
-    "botocore"
-    "cloudsplaining"
-    "cyclonedx-python-lib"
-    "dpath"
-    "igraph"
-    "importlib-metadata"
-    "license-expression"
-    "networkx"
-    "openai"
-    "packageurl-python"
-    "packaging"
-    "pycep-parser"
-    "rustworkx"
-    "schema"
-    "termcolor"
-    "urllib3"
-  ];
-
-  pythonRemoveDeps = [
-    # pythonRelaxDeps doesn't work with that one
-    "pycep-parser"
-  ];
-
-  build-system = with python3.pkgs; [ setuptools-scm ];
-
-  dependencies = with python3.pkgs; [
-    aiodns
-    aiohttp
-    aiomultiprocess
-    argcomplete
-    bc-detect-secrets
-    bc-jsonpath-ng
-    bc-python-hcl2
-    boto3
-    cachetools
-    charset-normalizer
-    cloudsplaining
-    colorama
-    configargparse
-    cyclonedx-python-lib
-    docker
-    dockerfile-parse
-    dpath
-    flake8
-    gitpython
-    igraph
-    jmespath
-    jsonschema
-    junit-xml
-    license-expression
-    networkx
-    openai
-    packaging
-    policyuniverse
-    prettytable
-    pycep-parser
-    pyyaml
-    pydantic
-    rustworkx
-    semantic-version
-    spdx-tools
-    tabulate
-    termcolor
-    tqdm
-    typing-extensions
-    update-checker
-  ];
-
-  nativeCheckInputs = with python3.pkgs; [
-    aioresponses
-    distutils
-    mock
-    pytest-asyncio
-    pytest-mock
-    pytest-xdist
-    pytestCheckHook
-    responses
-  ];
-
-  preCheck = ''
-    export HOME=$(mktemp -d);
-  '';
-
-  disabledTests = [
-    # No API key available
-    "api_key"
-    # Requires network access
-    "TestSarifReport"
-    "test_skip_mapping_default"
-    # Flake8 test
-    "test_file_with_class"
-    "test_dataclass_skip"
-    "test_typing_class_skip"
-    # Tests are comparing console output
-    "cli"
-    "console"
-    # Assertion error
-    "test_runner"
-    "test_same_resources_in_report_and_coordinator"
-    # AssertionError: assert ['<?xml versi...
-    "test_get_cyclonedx_report"
-    # Test fails on Hydra
-    "test_sast_js_filtered_files_by_ts"
-    # Timing sensitive
-    "test_non_multiline_pair_time_limit_creating_report"
-  ];
-
-  disabledTestPaths = [
-    # Tests are pulling from external sources
-    # https://github.com/bridgecrewio/checkov/blob/f03a4204d291cf47e3753a02a9b8c8d805bbd1be/.github/workflows/build.yml
-    "integration_tests/"
-    "tests/ansible/"
-    "tests/arm/"
-    "tests/bicep/"
-    "tests/cloudformation/"
-    "tests/common/"
-    "tests/dockerfile/"
-    "tests/generic_json/"
-    "tests/generic_yaml/"
-    "tests/github_actions/"
-    "tests/github/"
-    "tests/kubernetes/"
-    "tests/sca_package_2"
-    "tests/terraform/"
-    "cdk_integration_tests/"
-    "sast_integration_tests"
-    # Performance tests have no value for us
-    "performance_tests/test_checkov_performance.py"
-    # No Helm
-    "dogfood_tests/test_checkov_dogfood.py"
-  ];
-
-  pythonImportsCheck = [ "checkov" ];
-
-  postInstall = ''
-    chmod +x $out/bin/checkov
-  '';
-
-  meta = with lib; {
-    description = "Static code analysis tool for infrastructure-as-code";
-    homepage = "https://github.com/bridgecrewio/checkov";
-    changelog = "https://github.com/bridgecrewio/checkov/releases/tag/${version}";
-    longDescription = ''
-      Prevent cloud misconfigurations during build-time for Terraform, Cloudformation,
-      Kubernetes, Serverless framework and other infrastructure-as-code-languages.
-    '';
-    license = licenses.asl20;
-    maintainers = with maintainers; [
-      anhdle14
-      fab
-    ];
-  };
-}
diff --git a/pkgs/development/tools/analysis/checkov/flake8-compat-5.x.patch b/pkgs/development/tools/analysis/checkov/flake8-compat-5.x.patch
deleted file mode 100644
index 9bb019292536..000000000000
--- a/pkgs/development/tools/analysis/checkov/flake8-compat-5.x.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-diff --git a/flake8_plugins/flake8_class_attributes_plugin/tests/conftest.py b/flake8_plugins/flake8_class_attributes_plugin/tests/conftest.py
-index 1ad762aed..c91078dcf 100644
---- a/flake8_plugins/flake8_class_attributes_plugin/tests/conftest.py
-+++ b/flake8_plugins/flake8_class_attributes_plugin/tests/conftest.py
-@@ -1,6 +1,7 @@
- import ast
- import os
- 
-+import flake8
- from flake8.options.manager import OptionManager
- 
- from flake8_plugins.flake8_class_attributes_plugin.flake8_class_attributes.checker import ClassAttributesChecker
-@@ -17,7 +18,11 @@ def run_validator_for_test_file(filename, max_annotations_complexity=None,
-         raw_content = file_handler.read()
-     tree = ast.parse(raw_content)
- 
--    options = OptionManager('flake8_class_attributes_order', '0.1.3')
-+    options = OptionManager(
-+        version=flake8.__version__,
-+        plugin_versions='flake8_class_attributes_order: 0.1.3',
-+        parents=[],
-+        )
-     options.use_class_attributes_order_strict_mode = strict_mode
-     options.class_attributes_order = attributes_order
-     ClassAttributesChecker.parse_options(options)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d1fad5c7dcd1..fb3618d837a1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -287,8 +287,6 @@ with pkgs;
 
   chef-cli = callPackage ../tools/misc/chef-cli { };
 
-  checkov = callPackage ../development/tools/analysis/checkov { };
-
   clang-uml = callPackage ../by-name/cl/clang-uml/package.nix {
     stdenv = clangStdenv;
   };
