From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mpi4py: convert dependency mpi to python module
Date: Wed, 16 Apr 2025 19:17:25 +0000
Message-ID: <399291.patch.3f2710502ee9@nixpkgs.nixlore.dev>
In-Reply-To: <399291@nixpkgs.nixlore.dev>
References: <399291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399291/commits/3f2710502ee915ba66a95ae87cc7ca0386132f66
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mpi4py/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
index 5e1eecd4421a..eb2e0aafd749 100644
--- a/pkgs/development/python-modules/mpi4py/default.nix
+++ b/pkgs/development/python-modules/mpi4py/default.nix
@@ -5,6 +5,7 @@
   cython,
   setuptools,
   mpi,
+  toPythonModule,
   pytestCheckHook,
   mpiCheckPhaseHook,
 }:
@@ -31,7 +32,9 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    mpi
+    # Use toPythonModule so that also the mpi executables will be propagated to
+    # generated Python environment.
+    (toPythonModule mpi)
   ];
 
   pythonImportsCheck = [ "mpi4py" ];
