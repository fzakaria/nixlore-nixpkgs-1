From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.kubernetes-asyncio: init at 31.1.0
Date: Sun, 20 Oct 2024 21:18:54 +0000
Message-ID: <350098.patch.e4f927aa3758@nixpkgs.nixlore.dev>
In-Reply-To: <350098@nixpkgs.nixlore.dev>
References: <350098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350098/commits/e4f927aa37584684952f19eacbef0361fd952975
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kubernetes-asyncio/default.nix            | 69 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/development/python-modules/kubernetes-asyncio/default.nix

diff --git a/pkgs/development/python-modules/kubernetes-asyncio/default.nix b/pkgs/development/python-modules/kubernetes-asyncio/default.nix
new file mode 100644
index 000000000000..56d3e58b7a46
--- /dev/null
+++ b/pkgs/development/python-modules/kubernetes-asyncio/default.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  coreutils,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  aiohttp,
+  certifi,
+  python-dateutil,
+  pyyaml,
+  six,
+  urllib3,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "kubernetes-asyncio";
+  version = "31.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tomplus";
+    repo = "kubernetes_asyncio";
+    rev = "refs/tags/${version}";
+    hash = "sha256-YKBqhUeLqLiQ6bK235zTm4salnSLUxl4DUiFLQSjWqw=";
+  };
+
+  postPatch = ''
+    substituteInPlace kubernetes_asyncio/config/google_auth_test.py \
+      --replace-fail "/bin/echo" "${lib.getExe' coreutils "echo"}"
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    aiohttp
+    certifi
+    python-dateutil
+    pyyaml
+    six
+    urllib3
+  ];
+
+  pythonImportsCheck = [
+    "kubernetes_asyncio"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Python asynchronous client library for Kubernetes http://kubernetes.io";
+    homepage = "https://github.com/tomplus/kubernetes_asyncio";
+    changelog = "https://github.com/tomplus/kubernetes_asyncio/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e947b31d60cd..0d2f699680c2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6845,6 +6845,8 @@ self: super: with self; {
 
   kubernetes = callPackage ../development/python-modules/kubernetes { };
 
+  kubernetes-asyncio = callPackage ../development/python-modules/kubernetes-asyncio { };
+
   kurbopy = callPackage ../development/python-modules/kurbopy { };
 
   l18n = callPackage ../development/python-modules/l18n { };
