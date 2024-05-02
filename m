From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.htseq: format with nixfmt
Date: Thu, 02 May 2024 09:38:07 +0000
Message-ID: <308478.patch.455be5c8bcf0@nixpkgs.nixlore.dev>
In-Reply-To: <308478@nixpkgs.nixlore.dev>
References: <308478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308478/commits/455be5c8bcf0da7033b8d1c09ee2b97c88213aef
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/htseq/default.nix          | 31 ++++++++++++++-----
 1 file changed, 24 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/htseq/default.nix b/pkgs/development/python-modules/htseq/default.nix
index 9d69a8bfef54..1e95f31739b8 100644
--- a/pkgs/development/python-modules/htseq/default.nix
+++ b/pkgs/development/python-modules/htseq/default.nix
@@ -1,4 +1,15 @@
-{ lib, buildPythonPackage, fetchFromGitHub, cython, numpy, pysam, matplotlib, python, isPy27, isPy3k }:
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  cython,
+  numpy,
+  pysam,
+  matplotlib,
+  python,
+  isPy27,
+  isPy3k,
+}:
 buildPythonPackage rec {
   version = "0.12.4";
   format = "setuptools";
@@ -12,13 +23,19 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [ cython ];
-  propagatedBuildInputs = [ numpy pysam matplotlib ];
+  propagatedBuildInputs = [
+    numpy
+    pysam
+    matplotlib
+  ];
 
-  checkPhase = lib.optionalString isPy27 ''
-    ${python.interpreter} python2/test/test_general.py
-  '' + lib.optionalString isPy3k ''
-    ${python.interpreter} python3/test/test_general.py
-  '';
+  checkPhase =
+    lib.optionalString isPy27 ''
+      ${python.interpreter} python2/test/test_general.py
+    ''
+    + lib.optionalString isPy3k ''
+      ${python.interpreter} python3/test/test_general.py
+    '';
 
   meta = with lib; {
     homepage = "https://htseq.readthedocs.io/";
