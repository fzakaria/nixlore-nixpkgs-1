From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python3Packages.pyquil: refactor to pytestCheckXfailHook, increase test coverage
Date: Sun, 29 Oct 2023 14:21:59 +0000
Message-ID: <264175.patch.0299d0f9cfdb@nixpkgs.nixlore.dev>
In-Reply-To: <264175@nixpkgs.nixlore.dev>
References: <264175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264175/commits/0299d0f9cfdb33e6447d1932437ab056327d5369
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyquil/default.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pyquil/default.nix b/pkgs/development/python-modules/pyquil/default.nix
index c822014dd843..3a71b4406335 100644
--- a/pkgs/development/python-modules/pyquil/default.nix
+++ b/pkgs/development/python-modules/pyquil/default.nix
@@ -12,7 +12,7 @@
 , pytest-freezegun
 , pytest-httpx
 , pytest-mock
-, pytestCheckHook
+, pytestCheckXfailHook
 , pythonAtLeast
 , pythonOlder
 , pythonRelaxDepsHook
@@ -69,7 +69,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    pytestCheckHook
+    pytestCheckXfailHook
   ];
 
   checkInputs = [
@@ -82,18 +82,13 @@ buildPythonPackage rec {
   ];
 
   disabledTestPaths = [
-    # Tests require network access
+    # requires env.TEST_QUANTUM_PROCESSOR
     "test/e2e/"
     "test/unit/test_api.py"
-    "test/unit/test_engagement_manager.py"
+    # nearly 100% network tests
     "test/unit/test_operator_estimation.py"
-    "test/unit/test_wavefunction_simulator.py"
     "test/unit/test_compatibility_v2_operator_estimation.py"
-    "test/unit/test_compatibility_v2_quantum_computer.py"
     "test/unit/test_compatibility_v2_qvm.py"
-    "test/unit/test_quantum_computer.py"
-    "test/unit/test_qvm.py"
-    "test/unit/test_reference_wavefunction.py"
     # Out-dated
     "test/unit/test_qpu_client.py"
     "test/unit/test_qvm_client.py"
