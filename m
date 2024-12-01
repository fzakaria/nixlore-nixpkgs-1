From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.model2vec: init at 0.2.1.post1
Date: Sun, 01 Dec 2024 02:05:26 +0000
Message-ID: <360643.patch.8550a67a8994@nixpkgs.nixlore.dev>
In-Reply-To: <360643@nixpkgs.nixlore.dev>
References: <360643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360643/commits/8550a67a8994321079ad4117200e46280e282d71
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

format model2vec
---
 .../python-modules/model2vec/default.nix      | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/model2vec/default.nix

diff --git a/pkgs/development/python-modules/model2vec/default.nix b/pkgs/development/python-modules/model2vec/default.nix
new file mode 100644
index 000000000000..4d3366e1a535
--- /dev/null
+++ b/pkgs/development/python-modules/model2vec/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  setuptools-scm,
+  jinja2,
+  numpy,
+  rich,
+  safetensors,
+  tokenizers,
+  tqdm,
+  pytestCheckHook,
+  scikit-learn,
+  torch,
+  transformers,
+}:
+
+buildPythonPackage rec {
+  pname = "model2vec";
+  version = "0.3.3";
+  pyproject = true;
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  src = fetchFromGitHub {
+    owner = "MinishLab";
+    repo = "model2vec";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-piXpiZDOCnruHgP87dyKaqFcO6m4v8Adnkz5pw6q7+M=";
+  };
+
+  dependencies = [
+    jinja2
+    numpy
+    rich
+    safetensors
+    tokenizers
+    tqdm
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    torch
+    scikit-learn
+    torch
+    transformers
+  ];
+
+  pythonImportsCheck = [ "model2vec" ];
+
+  meta = {
+    description = "Fastest State-of-the-Art Static Embeddings in the World";
+    homepage = "https://minishlab.github.io/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b98b90954c29..4bcd65059a35 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8292,6 +8292,8 @@ self: super: with self; {
 
   model-checker = callPackage ../development/python-modules/model-checker { };
 
+  model2vec = callPackage ../development/python-modules/model2vec { };
+
   modelcif = callPackage ../development/python-modules/modelcif { };
 
   modeled = callPackage ../development/python-modules/modeled { };
