From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python314Packages.nnunetv2: init at 2.8.1
Date: Tue, 20 May 2025 19:10:43 +0000
Message-ID: <409156.patch.059c3f1f15a8@nixpkgs.nixlore.dev>
In-Reply-To: <409156@nixpkgs.nixlore.dev>
References: <409156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409156/commits/059c3f1f15a86775b86a2f573d5244f44dce5abb
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nn/nnunetv2/package.nix          |   1 +
 .../python-modules/nnunetv2/default.nix       | 102 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 105 insertions(+)
 create mode 100644 pkgs/by-name/nn/nnunetv2/package.nix
 create mode 100644 pkgs/development/python-modules/nnunetv2/default.nix

diff --git a/pkgs/by-name/nn/nnunetv2/package.nix b/pkgs/by-name/nn/nnunetv2/package.nix
new file mode 100644
index 000000000000..0d42d308b0cb
--- /dev/null
+++ b/pkgs/by-name/nn/nnunetv2/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: with python3Packages; toPythonApplication nnunetv2
diff --git a/pkgs/development/python-modules/nnunetv2/default.nix b/pkgs/development/python-modules/nnunetv2/default.nix
new file mode 100644
index 000000000000..eee619644b25
--- /dev/null
+++ b/pkgs/development/python-modules/nnunetv2/default.nix
@@ -0,0 +1,102 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  acvl-utils,
+  batchgenerators,
+  batchgeneratorsv2,
+  dicom2nifti,
+  dynamic-network-architectures,
+  einops,
+  graphviz,
+  matplotlib,
+  nibabel,
+  numpy,
+  pandas,
+  requests,
+  scikit-image,
+  scikit-learn,
+  scipy,
+  seaborn,
+  simpleitk,
+  tifffile,
+  torch,
+  tqdm,
+  yacs,
+}:
+
+buildPythonPackage rec {
+  pname = "nnunetv2";
+  version = "2.8.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "MIC-DKFZ";
+    repo = "nnUNet";
+    tag = "v${version}";
+    hash = "sha256-ldArSdKowetCMM2hv5f9y/VSvV1AMq7s0ysealNNKP8=";
+  };
+
+  # imagecodecs and several of its dependencies are not in Nixpkgs,
+  # but it's not actually imported by nnunet
+  # (probably used indirectly to allow reading from additional TIFF/JPEG formats)
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace-fail '"imagecodecs",' ""
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    acvl-utils
+    batchgenerators
+    batchgeneratorsv2
+    dicom2nifti
+    dynamic-network-architectures
+    einops
+    graphviz
+    matplotlib
+    nibabel
+    numpy
+    pandas
+    requests
+    scikit-image
+    scikit-learn
+    scipy
+    seaborn
+    simpleitk
+    tifffile
+    torch
+    tqdm
+    yacs
+  ];
+
+  pythonImportsCheck = [
+    "nnunetv2"
+    "nnunetv2.batch_running"
+    "nnunetv2.dataset_conversion"
+    "nnunetv2.ensembling"
+    "nnunetv2.evaluation"
+    "nnunetv2.experiment_planning"
+    "nnunetv2.imageio"
+    "nnunetv2.inference"
+    "nnunetv2.model_sharing"
+    "nnunetv2.postprocessing"
+    "nnunetv2.preprocessing"
+    "nnunetv2.run"
+    "nnunetv2.training"
+    "nnunetv2.utilities"
+  ];
+
+  doCheck = false; # see nnunetv2/tests/integration_tests, but too expensive to run
+
+  meta = {
+    description = "Automated pipeline for semantic segmentation of medical images";
+    homepage = "https://github.com/MIC-DKFZ/nnUNet";
+    changelog = "https://github.com/MIC-DKFZ/nnUNet/releases/tag/${src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b7efec94ecfa..945457c93978 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12392,6 +12392,8 @@ self: super: with self; {
 
   nnpdf = toPythonModule (pkgs.nnpdf.override { python3 = python; });
 
+  nnunetv2 = callPackage ../development/python-modules/nnunetv2 { };
+
   noaa-coops = callPackage ../development/python-modules/noaa-coops { };
 
   nocasedict = callPackage ../development/python-modules/nocasedict { };
