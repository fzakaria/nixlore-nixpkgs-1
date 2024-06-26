From: "Maximilian Ehlers" <maximilian@sodawa.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Updates qiskit to 1.1.1
Date: Wed, 26 Jun 2024 18:45:45 +0000
Message-ID: <322715.patch.4976d9eda3c2@nixpkgs.nixlore.dev>
In-Reply-To: <322715@nixpkgs.nixlore.dev>
References: <322715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322715/commits/4976d9eda3c29731c1ed2dee7bb7f38eea264624
X-GitHub-Login: b-m-f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Maximilian Ehlers <maximilian@sodawa.com>
---
 .../python-modules/qiskit/default.nix         | 93 +++++++++++--------
 1 file changed, 56 insertions(+), 37 deletions(-)

diff --git a/pkgs/development/python-modules/qiskit/default.nix b/pkgs/development/python-modules/qiskit/default.nix
index 84d68da4b937..c3f7992f5e18 100644
--- a/pkgs/development/python-modules/qiskit/default.nix
+++ b/pkgs/development/python-modules/qiskit/default.nix
@@ -1,67 +1,86 @@
 {
   lib,
   pythonOlder,
+  pythonAtLeast,
   buildPythonPackage,
   fetchFromGitHub,
+  rustPlatform,
 
   # build-system
   setuptools,
+  setuptools-rust,
+  rustc,
+  cargo,
 
   # Python Inputs
-  qiskit-aer,
-  qiskit-ibmq-provider,
-  qiskit-ignis,
-  qiskit-terra,
+  rustworkx,
+  numpy,
+  scipy,
+  sympy,
+  dill,
+  python-dateutil,
+  stevedore,
+  symengine,
+
   # Optional inputs
-  withOptionalPackages ? true,
-  qiskit-finance,
-  qiskit-machine-learning,
-  qiskit-nature,
-  qiskit-optimization,
   # Check Inputs
-  pytestCheckHook,
+  hypothesis,
+  ddt,
+  coverage,
+  stestr,
+  threadpoolctl,
 }:
 
-let
-  optionalQiskitPackages = [
-    qiskit-finance
-    qiskit-machine-learning
-    qiskit-nature
-    qiskit-optimization
-  ];
-in
 buildPythonPackage rec {
   pname = "qiskit";
-  # NOTE: This version denotes a specific set of subpackages. See https://qiskit.org/documentation/release_notes.html#version-history
-  version = "1.0.1";
+  version = "1.1.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
+  # disabled in sync with openstackdocstheme,
+  # It that is not disabled anymore, try building for a newer python version
+  # Can possibly be excluded somewhere in the dependency tree, but I could not
+  # find where
+  disabled = pythonOlder "3.6" || pythonAtLeast "3.12";
 
   src = fetchFromGitHub {
     owner = "Qiskit";
     repo = "qiskit";
     rev = "refs/tags/${version}";
-    hash = "sha256-Cjfn+9h8W08FcAlVC7b7O8Z+VGx5UeHosSgYJin/evE=";
+    hash = "sha256-kPYXM37CygY2VpmbE8q9bMXx/m1ni0CiYEUPPCQs2NA=";
   };
 
-  nativeBuildInputs = [ setuptools ];
-
-  propagatedBuildInputs = [
-    qiskit-aer
-    qiskit-ibmq-provider
-    qiskit-ignis
-    qiskit-terra
-  ] ++ lib.optionals withOptionalPackages optionalQiskitPackages;
+  nativeBuildInputs = [
+    setuptools
+    setuptools-rust
+    rustc
+    cargo
+    rustPlatform.cargoSetupHook
+  ];
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit src;
+    name = "${pname}-${version}";
+    hash = "sha256-O3mZb2f8NNlpReiLE7lEX83QNTCxdayu+zxBmG0PSXg=";
+  };
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  # these are taken from requirements-dev.txt test section
+  nativeCheckInputs = [
+    hypothesis
+    ddt
+    coverage
+    stestr
+    threadpoolctl
+  ];
 
-  pythonImportsCheck = [
-    "qiskit"
-    "qiskit.circuit"
-    "qiskit.ignis"
-    "qiskit.providers.aer"
-    "qiskit.providers.ibmq"
+  pythonImportsCheck = [ "qiskit" ];
+  dependencies = [
+    rustworkx
+    numpy
+    scipy
+    sympy
+    dill
+    python-dateutil
+    stevedore
+    symengine
   ];
 
   meta = with lib; {
