From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python311Packages.basicsr: init at 1.4.2
Date: Fri, 17 Nov 2023 03:54:13 +0000
Message-ID: <268015.patch.48068f0d1878@nixpkgs.nixlore.dev>
In-Reply-To: <268015@nixpkgs.nixlore.dev>
References: <268015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268015/commits/48068f0d187836d07097b324a985f5667173f172
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/basicsr/default.nix        | 75 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 77 insertions(+)
 create mode 100644 pkgs/development/python-modules/basicsr/default.nix

diff --git a/pkgs/development/python-modules/basicsr/default.nix b/pkgs/development/python-modules/basicsr/default.nix
new file mode 100644
index 000000000000..a6fecd6d075b
--- /dev/null
+++ b/pkgs/development/python-modules/basicsr/default.nix
@@ -0,0 +1,75 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+
+# build-system
+, cython
+, setuptools
+
+# dependencies
+, addict
+, future
+, lmdb
+, numpy
+, opencv4
+, pillow
+, pyyaml
+, requests
+, scikit-image
+, scipy
+, tensorboard
+, torch
+, torchvision
+, tqdm
+, yapf
+}:
+
+buildPythonPackage rec {
+  pname = "basicsr";
+  version = "1.4.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "XPixelGroup";
+    repo = "BasicSR";
+    rev = "v${version}";
+    hash = "sha256-UfwwwF0h0c5oPeGhj0w5Zw2edjPNoQWNG4pKHBwMU2I=";
+  };
+
+  nativeBuildInputs = [
+    cython
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    addict
+    future
+    lmdb
+    numpy
+    opencv4
+    pillow
+    pyyaml
+    requests
+    scikit-image
+    scipy
+    tensorboard
+    torch
+    torchvision
+    tqdm
+    yapf
+  ];
+
+  pythonImportsCheck = [
+    "basicsr"
+  ];
+
+  doCheck = false; # tests require a CUDA environment
+
+  meta = with lib; {
+    changelog = "https://github.com/XPixelGroup/BasicSR/releases/tag/v${version}";
+    description = "Open Source Image and Video Restoration Toolbox for Super-resolution, Denoise, Deblurring, etc. Currently, it includes EDSR, RCAN, SRResNet, SRGAN, ESRGAN, EDVR, BasicVSR, SwinIR, ECBSR, etc. Also support StyleGAN2, DFDNet";
+    homepage = "https://github.com/XPixelGroup/BasicSR";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4b29edee0ec6..902c583f36d5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1327,6 +1327,8 @@ self: super: with self; {
 
   basiciw = callPackage ../development/python-modules/basiciw { };
 
+  basicsr = callPackage ../development/python-modules/basicsr { };
+
   batchgenerators = callPackage ../development/python-modules/batchgenerators { };
 
   batchspawner = callPackage ../development/python-modules/batchspawner { };
