From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python311Packages.gfpgan: init at 1.3.8
Date: Fri, 17 Nov 2023 03:54:17 +0000
Message-ID: <268015.patch.2822ee601860@nixpkgs.nixlore.dev>
In-Reply-To: <268015@nixpkgs.nixlore.dev>
References: <268015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268015/commits/2822ee601860cb569f7310ad0682de2042cf158d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gfpgan/basicsr-1.4-compat.patch           | 14 +++
 .../python-modules/gfpgan/default.nix         | 91 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 107 insertions(+)
 create mode 100644 pkgs/development/python-modules/gfpgan/basicsr-1.4-compat.patch
 create mode 100644 pkgs/development/python-modules/gfpgan/default.nix

diff --git a/pkgs/development/python-modules/gfpgan/basicsr-1.4-compat.patch b/pkgs/development/python-modules/gfpgan/basicsr-1.4-compat.patch
new file mode 100644
index 000000000000..73dbc37a0ac7
--- /dev/null
+++ b/pkgs/development/python-modules/gfpgan/basicsr-1.4-compat.patch
@@ -0,0 +1,14 @@
+diff --git a/tests/test_gfpgan_model.py b/tests/test_gfpgan_model.py
+index 1408ddd..0c43cab 100644
+--- a/tests/test_gfpgan_model.py
++++ b/tests/test_gfpgan_model.py
+@@ -3,7 +3,8 @@ import torch
+ import yaml
+ from basicsr.archs.stylegan2_arch import StyleGAN2Discriminator
+ from basicsr.data.paired_image_dataset import PairedImageDataset
+-from basicsr.losses.losses import GANLoss, L1Loss, PerceptualLoss
++from basicsr.losses.gan_loss import GANLoss
++from basicsr.losses.basic_loss import L1Loss, PerceptualLoss
+ 
+ from gfpgan.archs.arcface_arch import ResNetArcFace
+ from gfpgan.archs.gfpganv1_arch import FacialComponentDiscriminator, GFPGANv1
diff --git a/pkgs/development/python-modules/gfpgan/default.nix b/pkgs/development/python-modules/gfpgan/default.nix
new file mode 100644
index 000000000000..7b9b7e050e92
--- /dev/null
+++ b/pkgs/development/python-modules/gfpgan/default.nix
@@ -0,0 +1,91 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+
+# build-system
+, cython_3
+, setuptools
+
+# dependencies
+, basicsr
+, facexlib
+, lmdb
+, numpy
+, opencv4
+, pyyaml
+, scipy
+, tensorboard
+, torch
+, torchvision
+, tqdm
+, yapf
+
+# tests
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "gfpgan";
+  version = "1.3.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "TencentARC";
+    repo = "GFPGAN";
+    rev = "v${version}";
+    hash = "sha256-frJ3hSniHvCSEPB1awJsXLuUxYRRMbV9GS4GSPKwXOg=";
+  };
+
+  patches = [
+    ./basicsr-1.4-compat.patch
+  ];
+
+  nativeBuildInputs = [
+    cython_3
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    basicsr
+    facexlib
+    lmdb
+    numpy
+    opencv4
+    pyyaml
+    scipy
+    tensorboard
+    torch
+    torchvision
+    tqdm
+    yapf
+  ];
+
+  pythonImportsCheck = [
+    "gfpgan"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # Torch not compiled with CUDA enabled
+    "test_basicblock"
+    "test_bottleneck"
+    "test_gfpgan_model"
+
+    # Requires network access
+    "test_gfpganer"
+
+    # v2.error: OpenCV(4.7.0) :-1: error: (-5:Bad argument) in function 'imencode'
+    "test_ffhq_degradation_dataset"
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/TencentARC/GFPGAN/releases/tag/v${version}";
+    description = "GFPGAN aims at developing Practical Algorithms for Real-world Face Restoration";
+    homepage = "https://github.com/TencentARC/GFPGAN";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 340e60effd13..5f5e1fe736e2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4449,6 +4449,8 @@ self: super: with self; {
 
   gflags = callPackage ../development/python-modules/gflags { };
 
+  gfpgan = callPackage ../development/python-modules/gfpgan { };
+
   ghapi = callPackage ../development/python-modules/ghapi { };
 
   ghdiff = callPackage ../development/python-modules/ghdiff { };
