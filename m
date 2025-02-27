From: "yomaq" <yomaq@bsjm.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pydantic-graph: init at 0.0.29
Date: Thu, 27 Feb 2025 04:32:26 +0000
Message-ID: <385468.patch.cdfc1de9bda5@nixpkgs.nixlore.dev>
In-Reply-To: <385468@nixpkgs.nixlore.dev>
References: <385468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385468/commits/cdfc1de9bda59a191f7f142e37d83c810c4ffc5f
X-GitHub-Login: yomaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pydantic-graph/default.nix | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/pydantic-graph/default.nix

diff --git a/pkgs/development/python-modules/pydantic-graph/default.nix b/pkgs/development/python-modules/pydantic-graph/default.nix
new file mode 100644
index 000000000000..29f516df305d
--- /dev/null
+++ b/pkgs/development/python-modules/pydantic-graph/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pydantic,
+  logfire-api,
+  httpx,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "pydantic-graph";
+  version = "0.0.29";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "pydantic";
+    repo = "pydantic-ai";
+    tag = "v${version}";
+    hash = "sha256-UT2Nls4JRy2grefIn+1z2V/YxWnrl0uzzjIkpqyDGZM=";
+  };
+
+  sourceRoot = "source/pydantic_graph";
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    pydantic
+    logfire-api
+    httpx
+  ];
+
+  nativeCheckInputs = [
+    pydantic
+    logfire-api
+    httpx
+  ];
+
+  pythonImportsCheck = [
+    "pydantic_graph"
+  ];
+
+  meta = {
+    description = "PydanticAI core logic with minimal required dependencies.";
+    homepage = "https://github.com/pydantic/pydantic-ai";
+    changelog = "https://github.com/pydantic/pydantic-ai/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yomaq ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 531c12d47472..985412f6d886 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11780,6 +11780,8 @@ self: super: with self; {
 
   pydantic-extra-types = callPackage ../development/python-modules/pydantic-extra-types { };
 
+  pydantic-graph = callPackage ../development/python-modules/pydantic-graph { };
+
   pydantic-scim = callPackage ../development/python-modules/pydantic-scim { };
 
   pydantic-settings = callPackage ../development/python-modules/pydantic-settings { };
