From: "Arne Keller" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pypy3Packages.pycodestyle: disable broken test
Date: Sun, 01 Jun 2025 12:04:44 +0000
Message-ID: <412921.patch.9d5a4d1cfe18@nixpkgs.nixlore.dev>
In-Reply-To: <412921@nixpkgs.nixlore.dev>
References: <412921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412921/commits/9d5a4d1cfe183a5d2f9272c136140589823f0b44
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PyPy still reports the old error message in this case.
---
 pkgs/development/python-modules/pycodestyle/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/pycodestyle/default.nix b/pkgs/development/python-modules/pycodestyle/default.nix
index 79d519fec6d2..17b39d3dabdb 100644
--- a/pkgs/development/python-modules/pycodestyle/default.nix
+++ b/pkgs/development/python-modules/pycodestyle/default.nix
@@ -5,6 +5,7 @@
   python,
   pytestCheckHook,
   setuptools,
+  isPyPy,
 }:
 
 buildPythonPackage rec {
@@ -30,6 +31,11 @@ buildPythonPackage rec {
     ${python.interpreter} -m pycodestyle --statistics pycodestyle.py
   '';
 
+  disabledTests = lib.optionals isPyPy [
+    # PyPy reports a SyntaxError instead of ValueError
+    "test_check_nullbytes"
+  ];
+
   meta = with lib; {
     changelog = "https://github.com/PyCQA/pycodestyle/blob/${version}/CHANGES.txt";
     description = "Python style guide checker";
