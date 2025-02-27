From: "yomaq" <yomaq@bsjm.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pydantic-ai-slim: init at 0.0.29
Date: Thu, 27 Feb 2025 04:32:27 +0000
Message-ID: <385468.patch.675ebaecd283@nixpkgs.nixlore.dev>
In-Reply-To: <385468@nixpkgs.nixlore.dev>
References: <385468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385468/commits/675ebaecd2834c0f508c15d0ea55b0dcbe47210a
X-GitHub-Login: yomaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pydantic-ai-slim/default.nix              | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/pydantic-ai-slim/default.nix

diff --git a/pkgs/development/python-modules/pydantic-ai-slim/default.nix b/pkgs/development/python-modules/pydantic-ai-slim/default.nix
new file mode 100644
index 000000000000..e662db5a395d
--- /dev/null
+++ b/pkgs/development/python-modules/pydantic-ai-slim/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pydantic,
+  logfire-api,
+  httpx,
+  eval-type-backport,
+  griffe,
+  pydantic-graph,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "pydantic-ai-slim";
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
+  sourceRoot = "source/pydantic_ai_slim";
+
+  dependencies = [
+    pydantic
+    logfire-api
+    httpx
+    eval-type-backport
+    griffe
+    pydantic-graph
+  ];
+
+  nativeCheckInputs = [
+    pydantic
+    logfire-api
+    httpx
+    eval-type-backport
+    griffe
+    pydantic-graph
+  ];
+
+  pythonImportsCheck = [
+    "pydantic-ai-slim[openai,vertexai,groq,anthropic,mistral,cohere]"
+  ];
+
+  meta = {
+    description = "Graph and finite state machine library";
+    homepage = "https://github.com/pydantic/pydantic-ai";
+    changelog = "https://github.com/pydantic/pydantic-ai/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yomaq ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 985412f6d886..09899d7c4bf8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11774,6 +11774,8 @@ self: super: with self; {
 
   pydantic_1 = callPackage ../development/python-modules/pydantic/1.nix { };
 
+  pydantic-ai-slim = callPackage ../development/python-modules/pydantic-ai-slim { };
+
   pydantic-compat = callPackage ../development/python-modules/pydantic-compat { };
 
   pydantic-core = callPackage ../development/python-modules/pydantic-core { };
