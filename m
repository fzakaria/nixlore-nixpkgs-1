From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python314Packages.batchgeneratorsv2: init at 0.3.0
Date: Tue, 20 May 2025 19:10:40 +0000
Message-ID: <409156.patch.57b3c3932b01@nixpkgs.nixlore.dev>
In-Reply-To: <409156@nixpkgs.nixlore.dev>
References: <409156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409156/commits/57b3c3932b01a10b10c9cb3b4d56f4b289229468
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../batchgeneratorsv2/default.nix             | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/batchgeneratorsv2/default.nix

diff --git a/pkgs/development/python-modules/batchgeneratorsv2/default.nix b/pkgs/development/python-modules/batchgeneratorsv2/default.nix
new file mode 100644
index 000000000000..87e9e24f6224
--- /dev/null
+++ b/pkgs/development/python-modules/batchgeneratorsv2/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  batchgenerators,
+  fft-conv-pytorch,
+  numpy,
+  torch,
+}:
+
+buildPythonPackage rec {
+  pname = "batchgeneratorsv2";
+  version = "0.3.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "MIC-DKFZ";
+    repo = "batchgeneratorsv2";
+    tag = "v${version}";
+    hash = "sha256-bHzNXR42gkYUHCy5d/LI3/LYqFDIpRe5nC3Jb4nSx6U=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    batchgenerators
+    fft-conv-pytorch
+    numpy
+    torch
+  ];
+
+  pythonImportsCheck = [
+    "batchgeneratorsv2"
+  ];
+
+  meta = {
+    description = "2D and 3D image data augmentation for deep learning";
+    homepage = "https://github.com/MIC-DKFZ/batchgeneratorsv2";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7ea5854874b1..e4801bfe54e1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2275,6 +2275,8 @@ self: super: with self; {
 
   batchgenerators = callPackage ../development/python-modules/batchgenerators { };
 
+  batchgeneratorsv2 = callPackage ../development/python-modules/batchgeneratorsv2 { };
+
   batchspawner = callPackage ../development/python-modules/batchspawner { };
 
   batinfo = callPackage ../development/python-modules/batinfo { };
