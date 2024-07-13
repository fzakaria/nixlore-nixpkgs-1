From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.neurafoil: init at 0.2.3
Date: Sat, 13 Jul 2024 02:20:58 +0000
Message-ID: <326696.patch.ac4629828845@nixpkgs.nixlore.dev>
In-Reply-To: <326696@nixpkgs.nixlore.dev>
References: <326696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326696/commits/ac4629828845be7a72fb94b32d586589adc5cc1f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/neuralfoil/default.nix     | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/neuralfoil/default.nix

diff --git a/pkgs/development/python-modules/neuralfoil/default.nix b/pkgs/development/python-modules/neuralfoil/default.nix
new file mode 100644
index 000000000000..f217b740e17e
--- /dev/null
+++ b/pkgs/development/python-modules/neuralfoil/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  numpy,
+  aerosandbox,
+  pytestCheckHook,
+}:
+
+buildPythonPackage {
+  pname = "neuralfoil";
+  version = "0.2.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "peterdsharpe";
+    repo = "NeuralFoil";
+    rev = "46cda4041134d1b1794d3a81761d8d3e63f20855";
+    hash = "sha256-kbPHPJh8xcIdPYIiaxwYqpfcnYzzDD6F0tG3flR0j3M=";
+  };
+
+  build-system = [ setuptools ];
+  dependencies = [
+    numpy
+    aerosandbox
+  ];
+
+  pythonImportsCheck = [ "neuralfoil" ];
+
+  nativeBuildInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Airfoil aerodynamics analysis tool using physics-informed machine learning, in pure Python/NumPy";
+    homepage = "https://github.com/peterdsharpe/NeuralFoil";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index adbda63981c4..af519225b952 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9098,6 +9098,8 @@ self: super: with self; {
 
   networkx = callPackage ../development/python-modules/networkx { };
 
+  neuralfoil = callPackage ../development/python-modules/neuralfoil { };
+
   neuron-full = pkgs.neuron-full.override { python3 = python; };
 
   neuronpy = toPythonModule neuron-full;
