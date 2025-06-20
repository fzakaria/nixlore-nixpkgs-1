From: "Johan Herland" <johan@herland.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytorch-tabnet: init at 4.1.0
Date: Fri, 20 Jun 2025 15:12:24 +0000
Message-ID: <418462.patch.91b9ffb05235@nixpkgs.nixlore.dev>
In-Reply-To: <418462@nixpkgs.nixlore.dev>
References: <418462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418462/commits/91b9ffb052351518fcde64b725340044a713b7d9
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytorch-tabnet/default.nix | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytorch-tabnet/default.nix

diff --git a/pkgs/development/python-modules/pytorch-tabnet/default.nix b/pkgs/development/python-modules/pytorch-tabnet/default.nix
new file mode 100644
index 000000000000..90b61e4aa897
--- /dev/null
+++ b/pkgs/development/python-modules/pytorch-tabnet/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fsspec,
+  numpy,
+  poetry-core,
+  pytestCheckHook,
+  scikit-learn,
+  scipy,
+  torch,
+  tqdm,
+  typing-extensions,
+}:
+
+buildPythonPackage rec {
+  pname = "pytorch-tabnet";
+  version = "4.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dreamquark-ai";
+    repo = "tabnet";
+    tag = "v${version}";
+    hash = "sha256-WyNGgAkNn5CaEuHWQ6Fjnvnrp+KONnxUQudd5ckvcsM=";
+  };
+
+  # Modernize poetry build setup
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'requires = ["poetry>=0.12"]' 'requires = ["poetry-core"]' \
+      --replace-fail 'build-backend = "poetry.masonry.api"' 'build-backend = "poetry.core.masonry.api"'
+  '';
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    numpy
+    scikit-learn
+    scipy
+    torch
+    tqdm
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    fsspec
+  ];
+
+  pythonImportsCheck = [ "pytorch_tabnet" ];
+
+  meta = {
+    description = "PyTorch implementation of TabNet";
+    homepage = "https://github.com/dreamquark-ai/tabnet";
+    changelog = "https://github.com/dreamquark-ai/tabnet/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jherland ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8e2bc6a2c695..82fc038aa82e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14735,6 +14735,8 @@ self: super: with self; {
 
   pytorch-pfn-extras = callPackage ../development/python-modules/pytorch-pfn-extras { };
 
+  pytorch-tabnet = callPackage ../development/python-modules/pytorch-tabnet { };
+
   pytorch3d = callPackage ../development/python-modules/pytorch3d { };
 
   pytouchline-extended = callPackage ../development/python-modules/pytouchline-extended { };
