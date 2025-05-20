From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python314Packages.acvl-utils: init at 0.2.7
Date: Tue, 20 May 2025 19:10:41 +0000
Message-ID: <409156.patch.ac11d8122b6a@nixpkgs.nixlore.dev>
In-Reply-To: <409156@nixpkgs.nixlore.dev>
References: <409156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409156/commits/ac11d8122b6a1417397dddc6847128ceb85d5ad1
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/acvl-utils/default.nix     | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/acvl-utils/default.nix

diff --git a/pkgs/development/python-modules/acvl-utils/default.nix b/pkgs/development/python-modules/acvl-utils/default.nix
new file mode 100644
index 000000000000..bd2e14e6d816
--- /dev/null
+++ b/pkgs/development/python-modules/acvl-utils/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  batchgenerators,
+  blosc2,
+  connected-components-3d,
+  numpy,
+  scikit-image,
+  simpleitk,
+  torch,
+  tqdm,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "acvl-utils";
+  version = "0.2.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "MIC-DKFZ";
+    repo = "acvl_utils";
+    tag = "v${version}";
+    hash = "sha256-lIKglZXHgJcWt0f6hu4Xq7PIUB5c9ERCB/cINwd7A8I=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    batchgenerators
+    blosc2
+    connected-components-3d
+    numpy
+    scikit-image
+    simpleitk
+    torch
+    tqdm
+  ];
+
+  pythonImportsCheck = [ "acvl_utils" ];
+
+  enabledTestPaths = [ "tests" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Utilities for medical imaging and deep learning from the ACVL lab";
+    homepage = "https://github.com/MIC-DKFZ/acvl_utils";
+    changelog = "https://github.com/MIC-DKFZ/acvl_utils/releases/tag/${src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e4801bfe54e1..a60d6fb460c1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -65,6 +65,8 @@ self: super: with self; {
 
   acunetix = callPackage ../development/python-modules/acunetix { };
 
+  acvl-utils = callPackage ../development/python-modules/acvl-utils { };
+
   adafruit-board-toolkit = callPackage ../development/python-modules/adafruit-board-toolkit { };
 
   adafruit-io = callPackage ../development/python-modules/adafruit-io { };
