From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.databricks-sdk: init at 0.34.0
Date: Mon, 07 Oct 2024 14:57:33 +0000
Message-ID: <347104.patch.72c657d85e42@nixpkgs.nixlore.dev>
In-Reply-To: <347104@nixpkgs.nixlore.dev>
References: <347104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347104/commits/72c657d85e42bc83a244e4f26b0ec8940d63e93e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/databricks-sdk/default.nix | 85 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 87 insertions(+)
 create mode 100644 pkgs/development/python-modules/databricks-sdk/default.nix

diff --git a/pkgs/development/python-modules/databricks-sdk/default.nix b/pkgs/development/python-modules/databricks-sdk/default.nix
new file mode 100644
index 000000000000..93292f7eec1e
--- /dev/null
+++ b/pkgs/development/python-modules/databricks-sdk/default.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  google-auth,
+  requests,
+
+  # tests
+  pyfakefs,
+  pytestCheckHook,
+  pytest-mock,
+  requests-mock,
+}:
+
+buildPythonPackage rec {
+  pname = "databricks-sdk";
+  version = "0.34.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "databricks";
+    repo = "databricks-sdk-py";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-pbOm1aTHtIAwk/TJ5CCT9/CqSTuHTWkRgJuflObkU54=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    google-auth
+    requests
+  ];
+
+  pythonImportsCheck = [
+    "databricks.sdk"
+  ];
+
+  nativeCheckInputs = [
+    pyfakefs
+    pytestCheckHook
+    pytest-mock
+    requests-mock
+  ];
+
+  disabledTests =
+    [
+      # Require internet access
+      # ValueError: default auth: cannot configure default credentials, please chec...
+      "test_azure_cli_does_not_specify_tenant_id_with_msi"
+      "test_azure_cli_fallback"
+      "test_azure_cli_user_no_management_access"
+      "test_azure_cli_user_with_management_access"
+      "test_azure_cli_with_warning_on_stderr"
+      "test_azure_cli_workspace_header_present"
+      "test_config_azure_cli_host"
+      "test_config_azure_cli_host_and_resource_id"
+      "test_config_azure_cli_host_and_resource_i_d_configuration_precedence"
+      "test_load_azure_tenant_id_404"
+      "test_load_azure_tenant_id_happy_path"
+      "test_load_azure_tenant_id_no_location_header"
+      "test_load_azure_tenant_id_unparsable_location_header"
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
+      # requests.exceptions.ChunkedEncodingError: ("Connection broken: ConnectionResetError(54, 'Connection reset by peer')", ConnectionResetError(54, 'Connection reset by peer'))
+      "test_github_oidc_flow_works_with_azure"
+    ];
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Databricks SDK for Python";
+    homepage = "https://github.com/databricks/databricks-sdk-py";
+    changelog = "https://github.com/databricks/databricks-sdk-py/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f7d6020211ec..b399ea5c2ea5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2876,6 +2876,8 @@ self: super: with self; {
 
   databricks-sql-connector = callPackage ../development/python-modules/databricks-sql-connector { };
 
+  databricks-sdk = callPackage ../development/python-modules/databricks-sdk { };
+
   dataclass-factory = callPackage ../development/python-modules/dataclass-factory { };
 
   dataclass-wizard = callPackage ../development/python-modules/dataclass-wizard { };
