From: "Aos Dabbagh" <25783780+aos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llm-claude-3: init at 0.10
Date: Fri, 10 Jan 2025 17:36:36 +0000
Message-ID: <372713.patch.35b1a913cf30@nixpkgs.nixlore.dev>
In-Reply-To: <372713@nixpkgs.nixlore.dev>
References: <372713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372713/commits/35b1a913cf30ff5d9d95b14e58ccdb75eea856ce
X-GitHub-Login: aos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a plugin for the already packaged `llm` software. There already
exists a PR for this here: https://github.com/NixOS/nixpkgs/pull/327800
but it has not gone anywhere after multiple months. I've decided to fork
and update it to the latest.

We also have other PRs that have been commited that add similr plugins at #359379 and #344746.
---
 .../python-modules/llm-claude-3/default.nix   | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/llm-claude-3/default.nix

diff --git a/pkgs/development/python-modules/llm-claude-3/default.nix b/pkgs/development/python-modules/llm-claude-3/default.nix
new file mode 100644
index 000000000000..3cdda1f457f6
--- /dev/null
+++ b/pkgs/development/python-modules/llm-claude-3/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  llm,
+  anthropic,
+  pytestCheckHook,
+  pytest-asyncio,
+  pytest-recording,
+  nix-update-script,
+}:
+
+buildPythonPackage rec {
+  pname = "llm-claude-3";
+  version = "0.10";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "simonw";
+    repo = "llm-claude-3";
+    tag = version;
+    hash = "sha256-3WQufuWlntywgVQUJeQoA3xXtCOIgbG+t4vnKRU0xPA=";
+  };
+
+  build-system = [
+    setuptools
+    llm
+  ];
+  dependencies = [ anthropic ];
+
+  # Otherwise tests will fail to create directory
+  # Permission denied: '/homeless-shelter'
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    pytest-recording
+  ];
+
+  pythonImportsCheck = [ "llm_claude_3" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "LLM plugin for interacting with the Claude 3 family of models";
+    homepage = "https://github.com/simonw/llm-claude-3";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ aos ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index abe85e67370d..37a1dc9c7a4a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7616,6 +7616,8 @@ self: super: with self; {
 
   llm = callPackage ../development/python-modules/llm { };
 
+  llm-claude-3 = callPackage ../development/python-modules/llm-claude-3 { };
+
   llm-cmd = callPackage ../development/python-modules/llm-cmd { };
 
   llm-gguf = callPackage ../development/python-modules/llm-gguf { };
