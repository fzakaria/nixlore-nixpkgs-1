From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] python312Packages.langchain-aws: init at 0.1.16
Date: Wed, 14 Aug 2024 22:07:13 +0000
Message-ID: <334715.patch.e687a395ab78@nixpkgs.nixlore.dev>
In-Reply-To: <334715@nixpkgs.nixlore.dev>
References: <334715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334715/commits/e687a395ab7872379bb996887cbfa288952d4b24
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-aws/default.nix  | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/langchain-aws/default.nix

diff --git a/pkgs/development/python-modules/langchain-aws/default.nix b/pkgs/development/python-modules/langchain-aws/default.nix
new file mode 100644
index 000000000000..29f0c2d5d644
--- /dev/null
+++ b/pkgs/development/python-modules/langchain-aws/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  boto3,
+  langchain-core,
+  numpy,
+  poetry-core,
+  pytestCheckHook,
+  pytest-asyncio,
+  nix-update-script,
+}:
+
+buildPythonPackage rec {
+  pname = "langchain-aws";
+  version = "0.1.16";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "langchain-ai";
+    repo = "langchain-aws";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-WICv4tD9abTLO6mp/gZ4dgYVWmLMdUHgkwpZPd+u+Ek=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "--snapshot-warn-unused" "" \
+      --replace-fail "--cov=langchain_aws" ""
+
+    ln -s ${langchain-core.src}/libs/standard-tests/langchain_standard_tests ./langchain_standard_tests
+  '';
+
+  sourceRoot = "${src.name}/libs/aws";
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    boto3
+    langchain-core
+    numpy
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pytestFlagsArray = [ "tests/unit_tests" ];
+
+  pythonImportsCheck = [ "langchain_aws" ];
+
+  meta = {
+    changelog = "https://github.com/langchain-ai/langchain-aws/releases/tag/v${version}";
+    description = "Build LangChain application on AWS";
+    homepage = "https://github.com/langchain-ai/langchain-aws/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      drupol
+      natsukium
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5134f53d3b4c..9667f6652a82 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6740,6 +6740,8 @@ self: super: with self; {
 
   langchain = callPackage ../development/python-modules/langchain { };
 
+  langchain-aws = callPackage ../development/python-modules/langchain-aws { };
+
   langchain-azure-dynamic-sessions = callPackage ../development/python-modules/langchain-azure-dynamic-sessions { };
 
   langchain-chroma = callPackage ../development/python-modules/langchain-chroma { };
