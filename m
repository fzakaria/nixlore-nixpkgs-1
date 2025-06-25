From: "jed-richards" <jed22richards@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.llm-perplexity: init at 2025.6.0
Date: Wed, 25 Jun 2025 20:15:13 +0000
Message-ID: <420024.patch.1e2188d53780@nixpkgs.nixlore.dev>
In-Reply-To: <420024@nixpkgs.nixlore.dev>
References: <420024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420024/commits/1e2188d537806b205079245c2e828daad6dd8461
X-GitHub-Login: jed-richards
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llm-perplexity/default.nix | 57 +++++++++++++++++++
 .../python-modules/llm/default.nix            |  1 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/llm-perplexity/default.nix

diff --git a/pkgs/development/python-modules/llm-perplexity/default.nix b/pkgs/development/python-modules/llm-perplexity/default.nix
new file mode 100644
index 000000000000..6c9f24df3236
--- /dev/null
+++ b/pkgs/development/python-modules/llm-perplexity/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  llm,
+  openai,
+
+  # tests
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
+  python-dotenv,
+  pillow,
+  llm-perplexity,
+}:
+buildPythonPackage rec {
+  pname = "llm-perplexity";
+  version = "2025.6.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "hex";
+    repo = "llm-perplexity";
+    tag = version;
+    hash = "sha256-LTf2TY5bjSb7ARXrhWj1ctGuMpnq2Kl/kv/hrgX/m/M=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    llm
+    openai
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+    python-dotenv
+    pillow
+  ];
+
+  pythonImportsCheck = [ "llm_perplexity" ];
+
+  passthru.tests = llm.mkPluginTest llm-perplexity;
+
+  meta = {
+    description = "LLM access to pplx-api";
+    homepage = "https://github.com/hex/llm-perplexity";
+    changelog = "https://github.com/hex/llm-perplexity/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jed-richards ];
+  };
+}
diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
index 70d606ec556b..da9d75d496eb 100644
--- a/pkgs/development/python-modules/llm/default.nix
+++ b/pkgs/development/python-modules/llm/default.nix
@@ -85,6 +85,7 @@ let
       llm-openai-plugin ? false,
       llm-openrouter ? false,
       llm-pdf-to-images ? false,
+      llm-perplexity ? false,
       llm-sentence-transformers ? false,
       llm-templates-fabric ? false,
       llm-templates-github ? false,
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e7f64b2eaa2b..12508f77f495 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8435,6 +8435,8 @@ self: super: with self; {
 
   llm-pdf-to-images = callPackage ../development/python-modules/llm-pdf-to-images { };
 
+  llm-perplexity = callPackage ../development/python-modules/llm-perplexity { };
+
   llm-sentence-transformers = callPackage ../development/python-modules/llm-sentence-transformers { };
 
   llm-templates-fabric = callPackage ../development/python-modules/llm-templates-fabric { };
