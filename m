From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pyinstaller: 6.10.0 -> 6.11.0
Date: Tue, 05 Nov 2024 22:42:42 +0000
Message-ID: <353927.patch.16aaf3b433f4@nixpkgs.nixlore.dev>
In-Reply-To: <353927@nixpkgs.nixlore.dev>
References: <353927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353927/commits/16aaf3b433f4b0ada61cb667507f94be171e7719
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://pyinstaller.org/en/v6.11.0/CHANGES.html
---
 .../python-modules/pyinstaller/default.nix    | 29 ++++++++++---------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/pyinstaller/default.nix b/pkgs/development/python-modules/pyinstaller/default.nix
index 36ce797b959f..b76b5bc2440a 100644
--- a/pkgs/development/python-modules/pyinstaller/default.nix
+++ b/pkgs/development/python-modules/pyinstaller/default.nix
@@ -1,35 +1,40 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchPypi,
+
+  # build-system
   setuptools,
+
+  # native dependencies
   zlib,
+
+  # dependencies
   altgraph,
+  macholib,
   packaging,
   pyinstaller-hooks-contrib,
-  testers,
-  pyinstaller,
-  glibc,
+
+  # tests
   binutils,
-  macholib,
-  installShellFiles,
-  stdenv,
+  glibc,
+  pyinstaller,
+  testers,
 }:
 
 buildPythonPackage rec {
   pname = "pyinstaller";
-  version = "6.10.0";
+  version = "6.11.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-FDhA+AVv97kQv48W9s2SzBCmwmgLt20KJdVY1UPSEnA=";
+    hash = "sha256-y01DOj2zDZ0Xz18s97tN+Ap4jUk8HWfdgi3FeR2YZK8=";
   };
 
   build-system = [ setuptools ];
 
-  nativeBuildInputs = [ installShellFiles ];
-
   buildInputs = [ zlib.dev ];
 
   dependencies = [
@@ -49,10 +54,6 @@ buildPythonPackage rec {
     ])
   ];
 
-  postInstall = ''
-    installManPage doc/pyinstaller.1 doc/pyi-makespec.1
-  '';
-
   pythonImportsCheck = [ "PyInstaller" ];
 
   passthru.tests.version = testers.testVersion {
