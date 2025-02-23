From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.qcs-sdk-python: 0.21.4 -> 0.21.12
Date: Sun, 23 Feb 2025 02:52:53 +0000
Message-ID: <384412.patch.65981df52bb8@nixpkgs.nixlore.dev>
In-Reply-To: <384412@nixpkgs.nixlore.dev>
References: <384412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384412/commits/65981df52bb82827db8556e0ece66d7bef0f0398
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rigetti/qcs-sdk-rust/compare/refs/tags/python/v0.21.4...0.21.12

Changelog: https://github.com/rigetti/qcs-sdk-rust/blob/python/v0.21.12/crates/python/CHANGELOG.md
---
 .../python-modules/qcs-sdk-python/default.nix     | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/qcs-sdk-python/default.nix b/pkgs/development/python-modules/qcs-sdk-python/default.nix
index 4f3d4ac0e538..1dba755dab02 100644
--- a/pkgs/development/python-modules/qcs-sdk-python/default.nix
+++ b/pkgs/development/python-modules/qcs-sdk-python/default.nix
@@ -18,26 +18,24 @@
 
 buildPythonPackage rec {
   pname = "qcs-sdk-python";
-  version = "0.21.4";
+  version = "0.21.12";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "rigetti";
     repo = "qcs-sdk-rust";
-    rev = "python/v${version}";
-    hash = "sha256-PIU/JPf4GcTl0LeT+BkzZTRzKUQT2BvNzBWP9+/RCKM=";
+    tag = "python/v${version}";
+    hash = "sha256-5tabdxMvYW0g2k48MTAm15+o/OI7yFyL19xirUBN7D4=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-j2qEjmmeUy+nqOrklGXW/tsGqNAs2SxuvVPW2ywXlsA=";
+    hash = "sha256-YOBI0q7OsjFhoQUO2K4Q3CprcxHgJbTmg+klXj41p0o=";
   };
 
   buildAndTestSubdir = "crates/python";
 
-  build-system = [
+  nativeBuildInputs = [
     rustPlatform.cargoSetupHook
     rustPlatform.maturinBuildHook
   ];
@@ -69,13 +67,14 @@ buildPythonPackage rec {
     "test_conjugate_pauli_by_clifford"
     "test_execute_qvm"
     "test_generate_randomized_benchmark_sequence"
+    "test_get_instruction_set_actitecture_public"
     "test_get_report"
     "test_get_version_info"
     "test_list_quantum_processors_timeout"
   ];
 
   meta = {
-    changelog = "https://github.com/rigetti/qcs-sdk-rust/blob/${src.rev}/crates/python/CHANGELOG.md";
+    changelog = "https://github.com/rigetti/qcs-sdk-rust/blob/${src.tag}/crates/python/CHANGELOG.md";
     description = "Python interface for the QCS Rust SDK";
     homepage = "https://github.com/rigetti/qcs-sdk-rust/tree/main/crates/python";
     license = lib.licenses.asl20;
