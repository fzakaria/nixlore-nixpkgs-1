From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ase: fix broken build in sandbox
Date: Mon, 30 Jun 2025 16:38:49 +0000
Message-ID: <421290.patch.86b0b391d6e0@nixpkgs.nixlore.dev>
In-Reply-To: <421290@nixpkgs.nixlore.dev>
References: <421290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421290/commits/86b0b391d6e08bc6d06d11641a60b5aa917b546b
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build from source, disable failing test, give Maatlab a writable temp dir.
---
 .../python-modules/ase/default.nix            | 22 +++++++++++++------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/ase/default.nix b/pkgs/development/python-modules/ase/default.nix
index f468c370481e..3e63165e589c 100644
--- a/pkgs/development/python-modules/ase/default.nix
+++ b/pkgs/development/python-modules/ase/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchPypi,
+  fetchFromGitLab,
   buildPythonPackage,
   isPy27,
   pythonAtLeast,
@@ -23,11 +23,12 @@ buildPythonPackage rec {
   version = "3.25.0";
   pyproject = true;
 
-  disabled = isPy27;
-
-  src = fetchPypi {
+  src = fetchFromGitLab {
     inherit pname version;
-    hash = "sha256-N0z4yp/liPBdboVto8nBfvJi3JaAJ7Ix1EkzQUDJYsI=";
+    owner = "ase";
+    repo = "ase";
+    tag = version;
+    hash = "sha256-yYFmbZoDemtu0whnExHJ9t+cK7ObWEj3XXijh+/Fx74=";
   };
 
   build-system = [ setuptools ];
@@ -51,6 +52,10 @@ buildPythonPackage rec {
     pytest-xdist
   ];
 
+  pytestFlagsArray = [
+    ''-m "not slow"'' # skip slow tests
+  ];
+
   disabledTests = [
     "test_fundamental_params"
     "test_ase_bandstructure"
@@ -62,18 +67,21 @@ buildPythonPackage rec {
     "test_pw_input_write_nested_flat" # Did not raise DeprecationWarning
     "test_fix_scaled" # Did not raise UserWarning
     "test_ipi_protocol" # flaky
+    "test_long" # fails in sandbox (issue loading Matlib)
   ] ++ lib.optionals (pythonAtLeast "3.12") [ "test_info_calculators" ];
 
   preCheck = ''
     export PATH="$out/bin:$PATH"
+    export MPLCONFIGDIR=$(mktemp -d)
   '';
 
   pythonImportsCheck = [ "ase" ];
 
-  meta = with lib; {
+  meta = {
     description = "Atomic Simulation Environment";
     homepage = "https://wiki.fysik.dtu.dk/ase/";
-    license = licenses.lgpl21Plus;
+    changelog = "https://wiki.fysik.dtu.dk/ase/releasenotes.html";
+    license = lib.licenses.lgpl21Plus;
     maintainers = [ ];
   };
 }
