From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.qiskit-terra: drop
Date: Tue, 15 Apr 2025 16:27:25 +0000
Message-ID: <398907.patch.78bfec276dce@nixpkgs.nixlore.dev>
In-Reply-To: <398907@nixpkgs.nixlore.dev>
References: <398907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398907/commits/78bfec276dceb6339d611aa077d05e1eaf13c88b
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qiskit-aer/default.nix           |  4 ++--
 .../python-modules/qiskit-finance/default.nix       |  4 ++--
 .../qiskit-machine-learning/default.nix             | 13 ++++++++-----
 .../python-modules/qiskit-nature/default.nix        |  4 ++--
 .../python-modules/qiskit-optimization/default.nix  |  4 ++--
 pkgs/development/python-modules/qiskit/default.nix  | 12 ++++++------
 pkgs/top-level/python-aliases.nix                   |  3 +++
 7 files changed, 25 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/qiskit-aer/default.nix b/pkgs/development/python-modules/qiskit-aer/default.nix
index 3163166ced01..5452fc5d98b8 100644
--- a/pkgs/development/python-modules/qiskit-aer/default.nix
+++ b/pkgs/development/python-modules/qiskit-aer/default.nix
@@ -23,7 +23,7 @@
   ddt,
   fixtures,
   pytest-timeout,
-  qiskit-terra,
+  qiskit,
   testtools,
 }:
 
@@ -123,7 +123,7 @@ buildPythonPackage rec {
     ddt
     fixtures
     pytest-timeout
-    qiskit-terra
+    qiskit
     testtools
   ];
 
diff --git a/pkgs/development/python-modules/qiskit-finance/default.nix b/pkgs/development/python-modules/qiskit-finance/default.nix
index 0fb5525fee2c..4f8075eecbc4 100644
--- a/pkgs/development/python-modules/qiskit-finance/default.nix
+++ b/pkgs/development/python-modules/qiskit-finance/default.nix
@@ -12,7 +12,7 @@
   numpy,
   pandas,
   psutil,
-  qiskit-terra,
+  qiskit,
   qiskit-optimization,
   scikit-learn,
   scipy,
@@ -50,7 +50,7 @@ buildPythonPackage rec {
     numpy
     pandas
     psutil
-    qiskit-terra
+    qiskit
     qiskit-optimization
     quandl
     scikit-learn
diff --git a/pkgs/development/python-modules/qiskit-machine-learning/default.nix b/pkgs/development/python-modules/qiskit-machine-learning/default.nix
index 7729729999c8..b4ffb3f5b954 100644
--- a/pkgs/development/python-modules/qiskit-machine-learning/default.nix
+++ b/pkgs/development/python-modules/qiskit-machine-learning/default.nix
@@ -11,7 +11,7 @@
   fastdtw,
   numpy,
   psutil,
-  qiskit-terra,
+  qiskit,
   scikit-learn,
   sparse,
   torch,
@@ -43,7 +43,7 @@ buildPythonPackage rec {
     numpy
     psutil
     torch
-    qiskit-terra
+    qiskit
     scikit-learn
     sparse
   ];
@@ -81,12 +81,15 @@ buildPythonPackage rec {
     "test_qgan_training"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Software for developing quantum computing programs";
     homepage = "https://qiskit.org";
     downloadPage = "https://github.com/QISKit/qiskit-optimization/releases";
     changelog = "https://qiskit.org/documentation/release_notes.html";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ drewrisinger ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      drewrisinger
+      guelakais
+    ];
   };
 }
diff --git a/pkgs/development/python-modules/qiskit-nature/default.nix b/pkgs/development/python-modules/qiskit-nature/default.nix
index 61710ba4c8e3..22c79ddbbf18 100644
--- a/pkgs/development/python-modules/qiskit-nature/default.nix
+++ b/pkgs/development/python-modules/qiskit-nature/default.nix
@@ -11,7 +11,7 @@
   h5py,
   numpy,
   psutil,
-  qiskit-terra,
+  qiskit,
   rustworkx,
   scikit-learn,
   scipy,
@@ -44,7 +44,7 @@ buildPythonPackage rec {
     h5py
     numpy
     psutil
-    qiskit-terra
+    qiskit
     rustworkx
     scikit-learn
     scipy
diff --git a/pkgs/development/python-modules/qiskit-optimization/default.nix b/pkgs/development/python-modules/qiskit-optimization/default.nix
index 539f7bcbe28b..b3d34b60174d 100644
--- a/pkgs/development/python-modules/qiskit-optimization/default.nix
+++ b/pkgs/development/python-modules/qiskit-optimization/default.nix
@@ -12,7 +12,7 @@
   docplex,
   networkx,
   numpy,
-  qiskit-terra,
+  qiskit,
   scipy,
   # Check Inputs
   pytestCheckHook,
@@ -46,7 +46,7 @@ buildPythonPackage rec {
     decorator
     networkx
     numpy
-    qiskit-terra
+    qiskit
     scipy
   ];
 
diff --git a/pkgs/development/python-modules/qiskit/default.nix b/pkgs/development/python-modules/qiskit/default.nix
index 7adec6a7cea2..94361377c346 100644
--- a/pkgs/development/python-modules/qiskit/default.nix
+++ b/pkgs/development/python-modules/qiskit/default.nix
@@ -1,8 +1,6 @@
 {
   stdenv,
   lib,
-  pythonAtLeast,
-  pythonOlder,
   buildPythonPackage,
   fetchFromGitHub,
   cargo,
@@ -26,6 +24,8 @@
   pillow,
   pydot,
   pylatexenc,
+  pythonOlder,
+  pythonAtLeast,
   seaborn,
 
   withCrosstalkPass ? false,
@@ -61,19 +61,19 @@ buildPythonPackage rec {
     tag = version;
     hash = "sha256-Dqd8ywnACfvrfY7Fzw5zYwhlsDvHZErPGvxBPs2pS04=";
   };
+  build-system = [ setuptools-rust ];
 
-  nativeBuildInputs = [
+  dependencies = [
     cargo
     rustc
     rustPlatform.cargoSetupHook
-    setuptools-rust
   ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
   cargoDeps = rustPlatform.fetchCargoTarball {
     inherit src pname version;
-    hash = "sha256-GVGSeNt11jw1jtBPcWq3YgjRpFnvDH/SN8CaLb5iM9Y=";
+    hash = "sha256-xjZQRvq9HTDpAJ0Uxmjct0GZZMrhka5FfrQclYQAtvM=";
   };
 
   propagatedBuildInputs =
@@ -94,7 +94,6 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [
     "qiskit"
-    "qiskit.pulse"
   ];
 
   meta = {
@@ -110,6 +109,7 @@ buildPythonPackage rec {
     maintainers = with lib.maintainers; [
       drewrisinger
       pandaman
+      guelakais
     ];
   };
 }
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 43c91f01609a..c053269f9a2b 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -641,6 +641,9 @@ mapAliases ({
   pyxb = throw "pyxb has been removed, its last release was in 2017 and it has finally been archived in April 2023."; # added 2024-01-05
   pyzufall = throw "pyzufall was removed, because it is no longer maintained"; # added 2024-05-14
   qasm2image = throw "qasm2image is no longer maintained (since November 2018), and is not compatible with the latest pythonPackages.qiskit versions."; # added 2020-12-09
+  qiskit-ibmq-provider = throw "qiskit-ibmq-provider is no longer maintained sinse Jul 24, 2024. It is now read-only.";
+  qiskit-ignis = throw "qiskit-ignis github repository doesn't exist anymore";
+  qiskit-terra = throw "qiskit-terra github repository doesn't exist anymore";
   qds-sdk = throw "qds-sdk was removed as it is unmaintained upstream and depends on the removed boto package"; # Added 2024-09-22
   qds_sdk = qds-sdk; # added 2023-10-21
   qmk-dotty-dict = throw "qmk-dotty-dict has been removed. It is no longer needed since the fixes have been merged into dotty-dict."; # added 2025-01-01
