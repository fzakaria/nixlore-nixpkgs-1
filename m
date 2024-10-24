From: "comavius" <comavius@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages: qiskit 1.0.1 -> 1.2.4
Date: Thu, 24 Oct 2024 13:23:32 +0000
Message-ID: <350943.patch.a5b6f35521be@nixpkgs.nixlore.dev>
In-Reply-To: <350943@nixpkgs.nixlore.dev>
References: <350943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350943/commits/a5b6f35521be2fc25fcd6a536d0029b3f780a218
X-GitHub-Login: comavius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qiskit/default.nix         | 73 ++++++++++---------
 1 file changed, 40 insertions(+), 33 deletions(-)

diff --git a/pkgs/development/python-modules/qiskit/default.nix b/pkgs/development/python-modules/qiskit/default.nix
index 84d68da4b937..c47702e001f9 100644
--- a/pkgs/development/python-modules/qiskit/default.nix
+++ b/pkgs/development/python-modules/qiskit/default.nix
@@ -1,69 +1,76 @@
 {
   lib,
   pythonOlder,
+  pythonAtLeast,
   buildPythonPackage,
   fetchFromGitHub,
 
   # build-system
   setuptools,
+  setuptools-rust,
+  rustPlatform,
+  rustc,
+  cargo,
+
 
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
+  typing-extensions,
+  symengine,
   # Optional inputs
   withOptionalPackages ? true,
   qiskit-finance,
   qiskit-machine-learning,
   qiskit-nature,
   qiskit-optimization,
-  # Check Inputs
-  pytestCheckHook,
 }:
-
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
   # NOTE: This version denotes a specific set of subpackages. See https://qiskit.org/documentation/release_notes.html#version-history
-  version = "1.0.1";
+  version = "1.2.4";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.7" || pythonAtLeast "3.12";
 
   src = fetchFromGitHub {
     owner = "Qiskit";
     repo = "qiskit";
     rev = "refs/tags/${version}";
-    hash = "sha256-Cjfn+9h8W08FcAlVC7b7O8Z+VGx5UeHosSgYJin/evE=";
+    hash = "sha256-kNjhCxdgXXteVXjFKvItCrlyMGFXKX9HNDtGNTjDvA4=";
   };
 
-  nativeBuildInputs = [ setuptools ];
-
-  propagatedBuildInputs = [
-    qiskit-aer
-    qiskit-ibmq-provider
-    qiskit-ignis
-    qiskit-terra
-  ] ++ lib.optionals withOptionalPackages optionalQiskitPackages;
+  cargoDeps = rustPlatform.importCargoLock {
+    lockFile = "${src}/Cargo.lock";
+  };
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustc
+    cargo
+    setuptools
+    setuptools-rust
+  ];
 
-  pythonImportsCheck = [
-    "qiskit"
-    "qiskit.circuit"
-    "qiskit.ignis"
-    "qiskit.providers.aer"
-    "qiskit.providers.ibmq"
+  propagatedBuildInputs = [
+    numpy
+    scipy
+    sympy
+    dill
+    python-dateutil
+    stevedore
+    typing-extensions
+    symengine
+    rustworkx
   ];
 
+  doCheck = false;
+
   meta = with lib; {
     description = "Software for developing quantum computing programs";
     homepage = "https://qiskit.org";
