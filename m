From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] python3Packages.domdf-python-tools: 3.9.0 -> 3.10.0
Date: Tue, 01 Apr 2025 12:02:02 +0000
Message-ID: <395156.patch.ab645772409b@nixpkgs.nixlore.dev>
In-Reply-To: <395156@nixpkgs.nixlore.dev>
References: <395156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395156/commits/ab645772409b34674ac3088b2ce65f63a59857d0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit was automatically generated using update-python-libraries.
---
 .../python-modules/domdf-python-tools/default.nix   | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/domdf-python-tools/default.nix b/pkgs/development/python-modules/domdf-python-tools/default.nix
index 832674256a0e..379447e35781 100644
--- a/pkgs/development/python-modules/domdf-python-tools/default.nix
+++ b/pkgs/development/python-modules/domdf-python-tools/default.nix
@@ -2,33 +2,28 @@
   buildPythonPackage,
   fetchPypi,
   lib,
-  setuptools,
+  hatch-requirements-txt,
   natsort,
   typing-extensions,
 }:
 buildPythonPackage rec {
   pname = "domdf-python-tools";
-  version = "3.9.0";
+  version = "3.10.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "domdf_python_tools";
-    hash = "sha256-H4qWlxF4MzpV4IPjVhDXaIzXYgrSuZeQFk4fwaNhTBg=";
+    hash = "sha256-KuMI0vTx6RRfX0ulf4QPv9HCmD7ibkgkNHeJZJ064pg=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ hatch-requirements-txt ];
 
   dependencies = [
     natsort
     typing-extensions
   ];
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail '"setuptools!=61.*,<=67.1.0,>=40.6.0"' '"setuptools"'
-  '';
-
   meta = {
     description = "Helpful functions for Python";
     homepage = "https://github.com/domdfcoding/domdf_python_tools";
