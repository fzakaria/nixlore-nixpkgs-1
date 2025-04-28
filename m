From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.litdata: init at 0.2.63
Date: Mon, 28 Apr 2025 19:06:16 +0000
Message-ID: <402600.patch.ee8cd7e22851@nixpkgs.nixlore.dev>
In-Reply-To: <402600@nixpkgs.nixlore.dev>
References: <402600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402600/commits/ee8cd7e22851a03414de2902f5a4357ecd97c248
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/litdata/default.nix        | 68 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/development/python-modules/litdata/default.nix

diff --git a/pkgs/development/python-modules/litdata/default.nix b/pkgs/development/python-modules/litdata/default.nix
new file mode 100644
index 000000000000..eec5535495c4
--- /dev/null
+++ b/pkgs/development/python-modules/litdata/default.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  boto3,
+  filelock,
+  lightning-utilities,
+  numpy,
+  obstore,
+  requests,
+  tifffile,
+  torch,
+  torchvision,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "litdata";
+  version = "0.2.63";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Lightning-AI";
+    repo = "litdata";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6wmMh1I41T4zI74QWl2nuiLE16RtQXRU2WIMpy4DU6w=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    boto3
+    filelock
+    lightning-utilities
+    numpy
+    obstore
+    requests
+    tifffile
+    torch
+    torchvision
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [
+    "litdata"
+    "litdata.cli"
+    "litdata.cli.handler"
+    "litdata.debugger"
+    "litdata.processing"
+    "litdata.streaming"
+    "litdata.utilities"
+  ];
+
+  doCheck = false; # uses lightning_sdk; only available on PyPI
+
+  meta = {
+    description = "Speed up model training by fixing data loading";
+    homepage = "https://github.com/Lightning-AI/litdata";
+    changelog = "https://github.com/Lightning-AI/litData/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+    mainProgram = "litdata";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1bb7709eab24..e3d938aa4d96 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9580,6 +9580,8 @@ self: super: with self; {
 
   lit = callPackage ../development/python-modules/lit { };
 
+  litdata = callPackage ../development/python-modules/litdata { };
+
   litecli = callPackage ../development/python-modules/litecli { };
 
   litellm = callPackage ../development/python-modules/litellm { };
