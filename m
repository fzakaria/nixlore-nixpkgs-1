From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llama-index-llms-llama-cpp: init at 0.3.0
Date: Sat, 30 Nov 2024 18:17:50 +0000
Message-ID: <360514.patch.e009b313dde7@nixpkgs.nixlore.dev>
In-Reply-To: <360514@nixpkgs.nixlore.dev>
References: <360514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360514/commits/e009b313dde787098a0343a63026b25f434203f2
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llama-index-llms-llama-cpp/default.nix    | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/llama-index-llms-llama-cpp/default.nix

diff --git a/pkgs/development/python-modules/llama-index-llms-llama-cpp/default.nix b/pkgs/development/python-modules/llama-index-llms-llama-cpp/default.nix
new file mode 100644
index 000000000000..b96413a8d51e
--- /dev/null
+++ b/pkgs/development/python-modules/llama-index-llms-llama-cpp/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonRelaxDepsHook,
+  fetchPypi,
+  poetry-core,
+  llama-cpp-python,
+  llama-index-core,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "llama-index-llms-llama-cpp";
+  version = "0.3.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchPypi {
+    pname = "llama_index_llms_llama_cpp";
+    inherit version;
+    hash = "sha256-1kDoUV0H/713zwB6SG86ZJilfQZHbG0JUuoWAYX9Qtc=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  pythonRemoveDeps = [
+    "llama-cpp-python"
+    "llama-index-core"
+  ];
+
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+  ];
+
+  dependencies = [
+    llama-cpp-python
+    llama-index-core
+  ];
+
+  pythonImportsCheck = [
+    "llama_index.llms.llama_cpp"
+  ];
+
+  meta = {
+    description = "Llama-index llms llama cpp integration";
+    homepage = "https://pypi.org/project/llama-index-llms-llama-cpp/";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b98b90954c29..334986f26bbb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7510,6 +7510,8 @@ self: super: with self; {
 
   llama-index-llms-ollama = callPackage ../development/python-modules/llama-index-llms-ollama { };
 
+  llama-index-llms-llama-cpp = callPackage ../development/python-modules/llama-index-llms-llama-cpp { };
+
   llama-index-llms-openai = callPackage ../development/python-modules/llama-index-llms-openai { };
 
   llama-index-llms-openai-like = callPackage ../development/python-modules/llama-index-llms-openai-like { };
