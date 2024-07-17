From: "jkachmar" <git@jkachmar.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.llm-claude-3: init at v0.4
Date: Wed, 17 Jul 2024 03:26:19 +0000
Message-ID: <327800.patch.5593f0583e40@nixpkgs.nixlore.dev>
In-Reply-To: <327800@nixpkgs.nixlore.dev>
References: <327800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327800/commits/5593f0583e400127b1ebb5f83a453bfed265fadb
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llm-claude-3/default.nix   | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/llm-claude-3/default.nix

diff --git a/pkgs/development/python-modules/llm-claude-3/default.nix b/pkgs/development/python-modules/llm-claude-3/default.nix
new file mode 100644
index 000000000000..b69b218e2969
--- /dev/null
+++ b/pkgs/development/python-modules/llm-claude-3/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  anthropic,
+  llm,
+  pytestCheckHook,
+  pytest,
+  pytest-recording,
+  nix-update-script,
+}:
+buildPythonPackage rec {
+  pname = "llm-claude-3";
+  version = "0.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "simonw";
+    repo = "llm-claude-3";
+    rev = "refs/tags/${version}";
+    hash = "sha256-5qF5BK319PNzB4XsLdYvtyq/SxBDdHJ9IoKWEnvNRp4=";
+  };
+
+  build-system = [ setuptools ];
+  buildInputs = [ llm ];
+  dependencies = [ anthropic ];
+  optional-dependencies = {
+    test = [
+      pytest
+      pytest-recording
+    ];
+  };
+
+  # Test suite requires network access to talk to Claude (duh).
+  nativeCheckInputs = [ pytestCheckHook ];
+  doCheck = false;
+  pythonImportsCheck = [ "llm_claude_3" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "LLM plugin for interacting with the Claude 3 family of models";
+    homepage = "https://github.com/simonw/llm-claude-3";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d876ee2929e5..cc1273ad26b3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7105,6 +7105,7 @@ self: super: with self; {
   };
 
   llm = callPackage ../development/python-modules/llm { };
+  llm-claude-3 = callPackage ../development/python-modules/llm-claude-3 { };
 
   llmx = callPackage ../development/python-modules/llmx { };
 
