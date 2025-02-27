From: "yomaq" <yomaq@bsjm.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pydantic-ai: init at 0.0.29
Date: Thu, 27 Feb 2025 04:32:28 +0000
Message-ID: <385468.patch.4e5591a19d50@nixpkgs.nixlore.dev>
In-Reply-To: <385468@nixpkgs.nixlore.dev>
References: <385468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385468/commits/4e5591a19d50729bbc88e6c02b193b2d14c36ea7
X-GitHub-Login: yomaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pydantic-ai/default.nix    | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/pydantic-ai/default.nix

diff --git a/pkgs/development/python-modules/pydantic-ai/default.nix b/pkgs/development/python-modules/pydantic-ai/default.nix
new file mode 100644
index 000000000000..da4da1ed5a71
--- /dev/null
+++ b/pkgs/development/python-modules/pydantic-ai/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pydantic-ai-slim,
+  pythonOlder,
+  pytestCheckHook,
+  pytest-vcr,
+  dirty-equals,
+}:
+
+buildPythonPackage rec {
+  pname = "pydantic-ai";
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
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    pydantic-ai-slim
+  ];
+
+  nativeCheckInputs = [
+    pydantic-ai-slim
+    pytest-vcr
+    dirty-equals
+    # pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "pydantic_ai"
+  ];
+
+  meta = {
+    description = "Agent Framework / shim to use Pydantic with LLMs";
+    homepage = "https://github.com/pydantic/pydantic-ai";
+    changelog = "https://github.com/pydantic/pydantic-ai/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yomaq ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 09899d7c4bf8..3cb677f52502 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11774,6 +11774,8 @@ self: super: with self; {
 
   pydantic_1 = callPackage ../development/python-modules/pydantic/1.nix { };
 
+  pydantic-ai = callPackage ../development/python-modules/pydantic-ai { };
+
   pydantic-ai-slim = callPackage ../development/python-modules/pydantic-ai-slim { };
 
   pydantic-compat = callPackage ../development/python-modules/pydantic-compat { };
