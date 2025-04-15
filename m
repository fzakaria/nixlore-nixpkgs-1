From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.qiskit: 1.2.2 -> 1.2.4
Date: Tue, 15 Apr 2025 16:27:24 +0000
Message-ID: <398907.patch.a2c7b04c4f3b@nixpkgs.nixlore.dev>
In-Reply-To: <398907@nixpkgs.nixlore.dev>
References: <398907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398907/commits/a2c7b04c4f3b4f302ecca7e9d3c02b0b2d408a17
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Qiskit/qiskit/releases/tag/1.2.4
---
 .../python-modules/qiskit/default.nix         | 113 ++++++++++++------
 1 file changed, 75 insertions(+), 38 deletions(-)

diff --git a/pkgs/development/python-modules/qiskit/default.nix b/pkgs/development/python-modules/qiskit/default.nix
index e120256b0e2d..7adec6a7cea2 100644
--- a/pkgs/development/python-modules/qiskit/default.nix
+++ b/pkgs/development/python-modules/qiskit/default.nix
@@ -1,42 +1,59 @@
 {
+  stdenv,
   lib,
+  pythonAtLeast,
   pythonOlder,
   buildPythonPackage,
   fetchFromGitHub,
+  cargo,
+  rustPlatform,
+  rustc,
+  libiconv,
 
-  # build-system
-  setuptools,
+  dill,
+  numpy,
+  python-dateutil,
+  rustworkx,
+  scipy,
+  setuptools-rust,
+  stevedore,
+  symengine,
+  sympy,
+  typing-extensions,
 
-  # Python Inputs
-  qiskit-aer,
-  qiskit-ibmq-provider,
-  qiskit-ignis,
-  qiskit-terra,
-  # Optional inputs
-  withOptionalPackages ? true,
-  qiskit-finance,
-  qiskit-machine-learning,
-  qiskit-nature,
-  qiskit-optimization,
-  # Check Inputs
-  pytestCheckHook,
+  withVisualization ? false,
+  matplotlib,
+  pillow,
+  pydot,
+  pylatexenc,
+  seaborn,
+
+  withCrosstalkPass ? false,
+  z3-solver,
+
+  withCspLayoutPass ? false,
+  python-constraint,
 }:
 
 let
-  optionalQiskitPackages = [
-    qiskit-finance
-    qiskit-machine-learning
-    qiskit-nature
-    qiskit-optimization
+  visualizationPackages = [
+    matplotlib
+    pillow
+    pydot
+    pylatexenc
+    seaborn
   ];
+  crosstalkPackages = [ z3-solver ];
+  cspLayoutPackages = [ python-constraint ];
 in
+
 buildPythonPackage rec {
   pname = "qiskit";
   # NOTE: This version denotes a specific set of subpackages. See https://qiskit.org/documentation/release_notes.html#version-history
   version = "1.3.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.8" || pythonAtLeast "3.13";
 
   src = fetchFromGitHub {
     owner = "Qiskit";
@@ -45,32 +62,52 @@ buildPythonPackage rec {
     hash = "sha256-Dqd8ywnACfvrfY7Fzw5zYwhlsDvHZErPGvxBPs2pS04=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  nativeBuildInputs = [
+    cargo
+    rustc
+    rustPlatform.cargoSetupHook
+    setuptools-rust
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
-  propagatedBuildInputs = [
-    qiskit-aer
-    qiskit-ibmq-provider
-    qiskit-ignis
-    qiskit-terra
-  ] ++ lib.optionals withOptionalPackages optionalQiskitPackages;
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit src pname version;
+    hash = "sha256-GVGSeNt11jw1jtBPcWq3YgjRpFnvDH/SN8CaLb5iM9Y=";
+  };
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  propagatedBuildInputs =
+    [
+      dill
+      numpy
+      python-dateutil
+      rustworkx
+      scipy
+      stevedore
+      symengine
+      sympy
+      typing-extensions
+    ]
+    ++ lib.optionals withVisualization visualizationPackages
+    ++ lib.optionals withCrosstalkPass crosstalkPackages
+    ++ lib.optionals withCspLayoutPass cspLayoutPackages;
 
   pythonImportsCheck = [
     "qiskit"
-    "qiskit.circuit"
-    "qiskit.ignis"
-    "qiskit.providers.aer"
-    "qiskit.providers.ibmq"
+    "qiskit.pulse"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Software for developing quantum computing programs";
-    homepage = "https://qiskit.org";
+    longDescription = ''
+      Open-source SDK for working with quantum computers at the level of
+      extended quantum circuits, operators, and primitives.
+    '';
+    homepage = "https://www.ibm.com/quantum/qiskit";
     downloadPage = "https://github.com/QISKit/qiskit/releases";
-    changelog = "https://qiskit.org/documentation/release_notes.html";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
+    changelog = "https://docs.quantum.ibm.com/api/qiskit/release-notes";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
       drewrisinger
       pandaman
     ];
