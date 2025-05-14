From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] python312Packages.llama-cloud-services: init at 0.6.22
Date: Wed, 14 May 2025 10:24:40 +0000
Message-ID: <406990.patch.1d3b8231495e@nixpkgs.nixlore.dev>
In-Reply-To: <406990@nixpkgs.nixlore.dev>
References: <406990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406990/commits/1d3b8231495e18e7febfe2b50db5c8bb4d9ed783
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Knowledge Agents and Management in the Cloud

https://github.com/run-llama/llama_cloud_services
---
 .../llama-cloud-services/default.nix          | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/llama-cloud-services/default.nix

diff --git a/pkgs/development/python-modules/llama-cloud-services/default.nix b/pkgs/development/python-modules/llama-cloud-services/default.nix
new file mode 100644
index 000000000000..ece413d0f18a
--- /dev/null
+++ b/pkgs/development/python-modules/llama-cloud-services/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  click,
+  deepdiff,
+  eval-type-backport,
+  fetchFromGitHub,
+  llama-cloud,
+  llama-index-core,
+  platformdirs,
+  poetry-core,
+  pydantic,
+  pytest-asyncio,
+  pytestCheckHook,
+  python-dotenv,
+}:
+
+buildPythonPackage rec {
+  pname = "llama-cloud-services";
+  version = "0.6.22";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "run-llama";
+    repo = "llama_cloud_services";
+    tag = "v${version}";
+    hash = "sha256-o2nSiMj/vQq4xWV0lgL3LUdlQg+3EzrhASfd0NILMfA=";
+  };
+
+  pythonRelaxDeps = [ "llama-cloud" ];
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    click
+    eval-type-backport
+    llama-cloud
+    llama-index-core
+    platformdirs
+    pydantic
+    python-dotenv
+  ];
+
+  # Missing dependency autoevals
+  doCheck = false;
+
+  pythonImportsCheck = [ "llama_cloud_services" ];
+
+  meta = {
+    description = "Knowledge Agents and Management in the Cloud";
+    homepage = "https://github.com/run-llama/llama_cloud_services";
+    changelog = "https://github.com/run-llama/llama_cloud_services/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eab2fc006ff1..53baf56bc30e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8096,6 +8096,8 @@ self: super: with self; {
 
   llama-cloud = callPackage ../development/python-modules/llama-cloud { };
 
+  llama-cloud-services = callPackage ../development/python-modules/llama-cloud-services { };
+
   llama-cpp-python = callPackage ../development/python-modules/llama-cpp-python { };
 
   llama-index = callPackage ../development/python-modules/llama-index { };
