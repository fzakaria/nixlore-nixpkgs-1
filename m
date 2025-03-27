From: "genga" <genga898@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.kopf: init at 1.37.5
Date: Thu, 27 Mar 2025 13:50:49 +0000
Message-ID: <393742.patch.eaff6236cc4c@nixpkgs.nixlore.dev>
In-Reply-To: <393742@nixpkgs.nixlore.dev>
References: <393742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393742/commits/eaff6236cc4c99f4ad6d5002a871268f8cc1b41b
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python312Packages.kopf: allow darwin local networking
---
 .../python-modules/kopf/default.nix           | 86 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 88 insertions(+)
 create mode 100644 pkgs/development/python-modules/kopf/default.nix

diff --git a/pkgs/development/python-modules/kopf/default.nix b/pkgs/development/python-modules/kopf/default.nix
new file mode 100644
index 000000000000..b36d8a983962
--- /dev/null
+++ b/pkgs/development/python-modules/kopf/default.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  pytestCheckHook,
+
+  setuptools,
+  setuptools-scm,
+  pyyaml,
+  aiohttp,
+  iso8601,
+  python-json-logger,
+  clickclick,
+  typing-extensions,
+
+  pytest-mock,
+  pytest-timeout,
+  pytest-asyncio,
+  pyngrok,
+  freezegun,
+  certvalidator,
+  aresponses,
+}:
+
+buildPythonPackage rec {
+  pname = "kopf";
+  version = "1.37.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "nolar";
+    repo = "kopf";
+    tag = version;
+    hash = "sha256-FwQnt5UoK+Qx7suFACwEtTIvBneJQ19/WmdelWmf+Z0=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    pyyaml
+    python-json-logger
+    aiohttp
+    iso8601
+    clickclick
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pyngrok
+    pytest-timeout
+    pytest-asyncio
+    pytest-mock
+    freezegun
+    certvalidator
+    aresponses
+  ];
+
+  disabledTestPaths = [
+    # Module astpath unavailable in nixpkgs
+    "tests/admission/test_certificates.py"
+    "tests/e2e/test_examples.py"
+
+    #Module certbuilder unavailable in nixpkgs
+    "tests/admission/test_webhook_detection.py"
+    "tests/admission/test_webhook_ngrok.py"
+    "tests/admission/test_webhook_server.py"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  pythonImportsCheck = [
+    "kopf"
+  ];
+
+  meta = {
+    description = "Python framework to write Kubernetes operators";
+    homepage = "https://kopf.readthedocs.io/";
+    changelog = "https://github.com/nolar/kopf/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ genga898 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ba4fe4aa1d7f..bdca329912e5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8433,6 +8433,8 @@ self: super: with self; {
 
   konnected = callPackage ../development/python-modules/konnected { };
 
+  kopf = callPackage ../development/python-modules/kopf { };
+
   korean-lunar-calendar = callPackage ../development/python-modules/korean-lunar-calendar { };
 
   kornia = callPackage ../development/python-modules/kornia { };
