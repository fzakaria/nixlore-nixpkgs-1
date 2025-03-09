From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdb2pqr: fix build
Date: Sun, 09 Mar 2025 03:54:14 +0000
Message-ID: <388360.patch.d60aee932d45@nixpkgs.nixlore.dev>
In-Reply-To: <388360@nixpkgs.nixlore.dev>
References: <388360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388360/commits/d60aee932d45f2fb239cc75c64d371ffd6b151c5
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pdb2pqr/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pdb2pqr/default.nix b/pkgs/development/python-modules/pdb2pqr/default.nix
index bc86b70cacfe..9d3065934ab0 100644
--- a/pkgs/development/python-modules/pdb2pqr/default.nix
+++ b/pkgs/development/python-modules/pdb2pqr/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   pythonOlder,
+  hatchling,
   mmcif-pdbx,
   numpy,
   propka,
@@ -16,7 +17,7 @@
 buildPythonPackage rec {
   pname = "pdb2pqr";
   version = "3.7.1";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -27,6 +28,10 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [ "docutils" ];
 
+  build-system = [
+    hatchling
+  ];
+
   propagatedBuildInputs = [
     mmcif-pdbx
     numpy
