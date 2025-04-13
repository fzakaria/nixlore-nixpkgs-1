From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.mpi4py: align with upstream checkPhase
Date: Sun, 13 Apr 2025 14:39:00 +0000
Message-ID: <398388.patch.61831e67cb21@nixpkgs.nixlore.dev>
In-Reply-To: <398388@nixpkgs.nixlore.dev>
References: <398388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398388/commits/61831e67cb21cec40fb6694ba8c550aa6e84d7c7
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For two reasons we should not use pytestCheckHook here:
1. Mpi based tests should be started with mpiexec, pytestCheckHook does not support this feature.
2. Some unittest examples are not compatible with pytest. When building mpi4py with mpich,
    'pytest test/test_util_pool.py' will throw moduleNotFoundError "cannot import test_util_pool",
    while 'python  test/test_util_pool.py' succeeds.
---
 .../python-modules/mpi4py/default.nix         | 23 +++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
index 05208b24abda..624d8b18df48 100644
--- a/pkgs/development/python-modules/mpi4py/default.nix
+++ b/pkgs/development/python-modules/mpi4py/default.nix
@@ -5,7 +5,6 @@
   cython,
   setuptools,
   mpi,
-  pytestCheckHook,
   mpiCheckPhaseHook,
 }:
 
@@ -37,10 +36,30 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "mpi4py" ];
 
   nativeCheckInputs = [
-    pytestCheckHook
     mpiCheckPhaseHook
   ];
 
+  doCheck = true;
+
+  # follow the upstream check process in ci-test.yml
+  checkPhase = ''
+    runHook preCheck
+
+    for nproc in {1..2}; do
+      echo "Testing mpi4py (np=$nproc)"
+      mpiexec -n $nproc python test/main.py
+      echo "Testing mpi4py.futures (np=$nproc)"
+      mpiexec -n $nproc python demo/futures/test_futures.py
+    done
+
+    echo "Testing mpi4py.run"
+    python demo/test-run/test_run.py
+    echo "Testing init-fini"
+    bash demo/init-fini/run.sh
+
+    runHook postCheck
+  '';
+
   passthru = {
     inherit mpi;
   };
