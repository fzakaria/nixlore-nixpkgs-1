From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python314Packages.fft-conv-pytorch: init at 1.2.0
Date: Tue, 20 May 2025 19:10:39 +0000
Message-ID: <409156.patch.851b2ec823b9@nixpkgs.nixlore.dev>
In-Reply-To: <409156@nixpkgs.nixlore.dev>
References: <409156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409156/commits/851b2ec823b98b6dc0e9580a4cbd634b292b69ae
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fft-conv-pytorch/default.nix              | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/fft-conv-pytorch/default.nix

diff --git a/pkgs/development/python-modules/fft-conv-pytorch/default.nix b/pkgs/development/python-modules/fft-conv-pytorch/default.nix
new file mode 100644
index 000000000000..1b0777e71870
--- /dev/null
+++ b/pkgs/development/python-modules/fft-conv-pytorch/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  numpy,
+  torch,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "fft-conv-pytorch";
+  version = "1.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "fkodom";
+    repo = "fft-conv-pytorch";
+    tag = version;
+    hash = "sha256-SPoGmJ3cooztDsJl9jTzcSREhAHA8W4AIeHWbj9w8oM=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    numpy
+    torch
+  ];
+
+  env.FFT_CONV_PYTORCH_VERSION = version;
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "fft_conv_pytorch"
+  ];
+
+  meta = {
+    description = "Implementation of 1D, 2D, and 3D FFT convolutions in PyTorch";
+    homepage = "https://github.com/fkodom/fft-conv-pytorch";
+    changelog = "https://github.com/fkodom/fft-conv-pytorch/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 694a431febfc..7ea5854874b1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6173,6 +6173,8 @@ self: super: with self; {
 
   ffpyplayer = callPackage ../development/python-modules/ffpyplayer { };
 
+  fft-conv-pytorch = callPackage ../development/python-modules/fft-conv-pytorch { };
+
   fhirpy = callPackage ../development/python-modules/fhirpy { };
 
   fiblary3-fork = callPackage ../development/python-modules/fiblary3-fork { };
