From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.mcpadapt: init at 0.0.15
Date: Fri, 21 Mar 2025 09:31:44 +0000
Message-ID: <391788.patch.56561382a60c@nixpkgs.nixlore.dev>
In-Reply-To: <391788@nixpkgs.nixlore.dev>
References: <391788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391788/commits/56561382a60c15ad227ff689c05ebe5c6b4419f3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MCP servers tool

https://github.com/grll/mcpadapt
---
 .../python-modules/mcpadapt/default.nix       | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/mcpadapt/default.nix

diff --git a/pkgs/development/python-modules/mcpadapt/default.nix b/pkgs/development/python-modules/mcpadapt/default.nix
new file mode 100644
index 000000000000..26de74d821ca
--- /dev/null
+++ b/pkgs/development/python-modules/mcpadapt/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  jsonref,
+  langchain,
+  langgraph,
+  llama-index,
+  mcp,
+  pytest-asyncio,
+  pytestCheckHook,
+  python-dotenv,
+  smolagents,
+}:
+
+buildPythonPackage rec {
+  pname = "mcpadapt";
+  version = "0.0.15";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "grll";
+    repo = "mcpadapt";
+    tag = "v${version}";
+    hash = "sha256-Cpm6jfdAyhMNc3bnDcF42G24VdStM2OpDTsGHS4IEMM=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    jsonref
+    mcp
+    python-dotenv
+  ];
+
+  optional-dependencies = {
+    langchain = [
+      langchain
+      # langchain-anthropic
+      langgraph
+    ];
+    llamaindex = [ llama-index ];
+  };
+
+  pythonImportsCheck = [ "mcpadapt" ];
+
+  # Circular dependency smolagents
+  doCheck = false;
+
+  meta = {
+    description = "MCP servers tool";
+    homepage = "https://github.com/grll/mcpadapt";
+    changelog = "https://github.com/grll/mcpadapt/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 91c1643f8a60..02c83b6f8cdc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8226,6 +8226,8 @@ self: super: with self; {
 
   mcp = callPackage ../development/python-modules/mcp { };
 
+  mcpadapt = callPackage ../development/python-modules/mcpadapt { };
+
   mcstatus = callPackage ../development/python-modules/mcstatus { };
 
   mcuuid = callPackage ../development/python-modules/mcuuid { };
