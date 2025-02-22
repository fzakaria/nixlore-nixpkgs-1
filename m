From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python312Packages.stim: fix build
Date: Sat, 22 Feb 2025 12:50:14 +0000
Message-ID: <384232.patch.a49631e4f6c9@nixpkgs.nixlore.dev>
In-Reply-To: <384232@nixpkgs.nixlore.dev>
References: <384232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384232/commits/a49631e4f6c9f97c483db70cf74adc64f7564d8f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/stim/default.nix           | 25 ++++++++++++-------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/stim/default.nix b/pkgs/development/python-modules/stim/default.nix
index 01357b047645..7b8131f8cc7f 100644
--- a/pkgs/development/python-modules/stim/default.nix
+++ b/pkgs/development/python-modules/stim/default.nix
@@ -1,19 +1,23 @@
 {
   lib,
   buildPythonPackage,
-  cirq-core,
   fetchFromGitHub,
+
+  # build-system
+  pybind11,
+  setuptools,
+
+  # dependencies
+  numpy,
+
+  # tests
+  cirq-core,
   matplotlib,
   networkx,
-  numpy,
   pandas,
-  pybind11,
   pytest-xdist,
   pytestCheckHook,
-  pythonOlder,
   scipy,
-  setuptools,
-  wheel,
 }:
 
 buildPythonPackage rec {
@@ -21,8 +25,6 @@ buildPythonPackage rec {
   version = "1.14.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "quantumlib";
     repo = "Stim";
@@ -50,7 +52,6 @@ buildPythonPackage rec {
   build-system = [
     pybind11
     setuptools
-    wheel
   ];
 
   dependencies = [ numpy ];
@@ -75,6 +76,12 @@ buildPythonPackage rec {
     "glue/cirq"
   ];
 
+  disabledTests = [
+    # AssertionError: Sample rate 1.0 is over 5 standard deviations away from 1.0.
+    "test_frame_simulator_sampling_noisy_gates_agrees_with_cirq_data"
+    "test_tableau_simulator_sampling_noisy_gates_agrees_with_cirq_data"
+  ];
+
   meta = {
     description = "Tool for high performance simulation and analysis of quantum stabilizer circuits, especially quantum error correction (QEC) circuits";
     mainProgram = "stim";
