From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mpi4py: 4.0.1 -> 4.0.2
Date: Sun, 02 Feb 2025 15:09:01 +0000
Message-ID: <378846.patch.2d271095d860@nixpkgs.nixlore.dev>
In-Reply-To: <378846@nixpkgs.nixlore.dev>
References: <378846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378846/commits/2d271095d8604fbd6d6fbe03a0437efc20dbc7d9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mpi4py/mpi4py/compare/refs/tags/4.0.1...4.0.2
---
 .../python-modules/mpi4py/default.nix         | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
index e8d3ac8be8ac..e16d2cf007d6 100644
--- a/pkgs/development/python-modules/mpi4py/default.nix
+++ b/pkgs/development/python-modules/mpi4py/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
-  fetchFromGitHub,
   buildPythonPackage,
+  fetchFromGitHub,
   cython,
   setuptools,
   mpi,
@@ -11,36 +11,37 @@
 
 buildPythonPackage rec {
   pname = "mpi4py";
-  version = "4.0.1";
+  version = "4.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "mpi4py";
     owner = "mpi4py";
-    rev = version;
-    hash = "sha256-pH4z+hyoFOSAUlXv9EKO54/SM5HyLxv7B+18xBidH2Q=";
+    tag = version;
+    hash = "sha256-hsP4aonjiBit2un6EQWQxF+lVjsnMFFqLaAOqBWAzgo=";
   };
 
   build-system = [
     cython
     setuptools
+  ];
+
+  nativeBuildInputs = [
     mpi
   ];
+
   dependencies = [
     mpi
   ];
 
+  pythonImportsCheck = [ "mpi4py" ];
+
   __darwinAllowLocalNetworking = true;
 
   nativeCheckInputs = [
     pytestCheckHook
     mpiCheckPhaseHook
   ];
-  doCheck = true;
-  disabledTestPaths = [
-    # Almost all tests in this file fail (TODO: Report about this upstream..)
-    "test/test_spawn.py"
-  ];
 
   passthru = {
     inherit mpi;
@@ -49,6 +50,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python bindings for the Message Passing Interface standard";
     homepage = "https://github.com/mpi4py/mpi4py";
+    changelog = "https://github.com/mpi4py/mpi4py/blob/${version}/CHANGES.rst";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ doronbehar ];
   };
