From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.mpi4py: disable failing tests with mpich
Date: Tue, 15 Apr 2025 17:16:39 +0000
Message-ID: <398920.patch.fdf3ff025124@nixpkgs.nixlore.dev>
In-Reply-To: <398920@nixpkgs.nixlore.dev>
References: <398920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398920/commits/fdf3ff025124e116f9e9f81f6833091b5ae718e4
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mpi4py/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
index 05208b24abda..5e1eecd4421a 100644
--- a/pkgs/development/python-modules/mpi4py/default.nix
+++ b/pkgs/development/python-modules/mpi4py/default.nix
@@ -40,6 +40,14 @@ buildPythonPackage rec {
     pytestCheckHook
     mpiCheckPhaseHook
   ];
+  disabledTestPaths = lib.optionals (mpi.pname == "mpich") [
+    # These tests from some reason cause pytest to crash, and therefor it is
+    # hard to debug them. Upstream mentions these tests to raise issues in
+    # https://github.com/mpi4py/mpi4py/issues/418  but the workaround suggested
+    # there (setting MPI4PY_RC_RECV_MPROBE=0) doesn't work.
+    "test/test_util_pool.py"
+    "demo/futures/test_futures.py"
+  ];
 
   passthru = {
     inherit mpi;
