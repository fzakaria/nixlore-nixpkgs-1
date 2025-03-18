From: "Nick Lewis" <nick@floxdev.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.openfga-sdk: init at 0.9.1
Date: Tue, 18 Mar 2025 22:17:23 +0000
Message-ID: <391096.patch.5840412fdf28@nixpkgs.nixlore.dev>
In-Reply-To: <391096@nixpkgs.nixlore.dev>
References: <391096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391096/commits/5840412fdf2848e2a345ef4de9d79bbf4270dfa8
X-GitHub-Login: nicklewis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openfga-sdk/default.nix    | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/openfga-sdk/default.nix

diff --git a/pkgs/development/python-modules/openfga-sdk/default.nix b/pkgs/development/python-modules/openfga-sdk/default.nix
new file mode 100644
index 000000000000..390f30cf1812
--- /dev/null
+++ b/pkgs/development/python-modules/openfga-sdk/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonAtLeast,
+  pytestCheckHook,
+  aiohttp,
+  build,
+  mock,
+  opentelemetry-api,
+  pytest-asyncio,
+  pytest-cov-stub,
+  python-dateutil,
+  setuptools,
+  urllib3,
+}:
+
+buildPythonPackage rec {
+  pname = "openfga-sdk";
+  version = "0.9.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "openfga";
+    repo = "python-sdk";
+    tag = "v${version}";
+    hash = "sha256-+4Np406HAB6uHZhDUUSn9aDbuC4/G172+TZ560rYjlk=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    build
+    opentelemetry-api
+    python-dateutil
+    urllib3
+  ];
+
+  pythonImportsCheck = [ "openfga_sdk" ];
+
+  nativeCheckInputs = [
+    mock
+    pytest-cov-stub
+    pytestCheckHook
+  ] ++ lib.optionals (pythonAtLeast "3.13") [ pytest-asyncio ];
+
+  disabledTests = lib.optionals (pythonAtLeast "3.13") [
+    # These fail due to a race condition in the test mocks
+    "test_client_batch_check_multiple_request"
+    "test_client_batch_check_multiple_request_fail"
+  ];
+
+  meta = {
+    changelog = "https://github.com/openfga/python-sdk/blob/v${version}/CHANGELOG.md";
+    description = "Fine-Grained Authorization solution for Python";
+    homepage = "https://github.com/openfga/python-sdk";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nicklewis ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1613dfd9e0b5..9134b5f34459 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10320,6 +10320,8 @@ self: super: with self; {
 
   openevsewifi = callPackage ../development/python-modules/openevsewifi { };
 
+  openfga-sdk = callPackage ../development/python-modules/openfga-sdk { };
+
   openhomedevice = callPackage ../development/python-modules/openhomedevice { };
 
   openidc-client = callPackage ../development/python-modules/openidc-client { };
