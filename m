From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/29] python311Packages.jupyter-c-kernel: modernize
Date: Mon, 12 Aug 2024 00:49:58 +0000
Message-ID: <334019.patch.b52da3f4f907@nixpkgs.nixlore.dev>
In-Reply-To: <334019@nixpkgs.nixlore.dev>
References: <334019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334019/commits/b52da3f4f9078f1622f18fa8428f733597e19385
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jupyter-c-kernel/default.nix          | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter-c-kernel/default.nix b/pkgs/development/python-modules/jupyter-c-kernel/default.nix
index 77c3f6379f16..ba5b3ff85d40 100644
--- a/pkgs/development/python-modules/jupyter-c-kernel/default.nix
+++ b/pkgs/development/python-modules/jupyter-c-kernel/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  setuptools,
   fetchPypi,
   ipykernel,
   gcc,
@@ -9,7 +10,7 @@
 buildPythonPackage rec {
   pname = "jupyter-c-kernel";
   version = "1.2.2";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "jupyter_c_kernel";
@@ -19,10 +20,12 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace jupyter_c_kernel/kernel.py \
-      --replace "'gcc'" "'${gcc}/bin/gcc'"
+      --replace-fail "'gcc'" "'${gcc}/bin/gcc'"
   '';
 
-  propagatedBuildInputs = [ ipykernel ];
+  build-system = [ setuptools ];
+
+  dependencies = [ ipykernel ];
 
   # no tests in repository
   doCheck = false;
