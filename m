From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] python312Packages.qrcode: 7.4.2 -> 8.0
Date: Mon, 21 Oct 2024 22:29:09 +0000
Message-ID: <350361.patch.10c92665ec38@nixpkgs.nixlore.dev>
In-Reply-To: <350361@nixpkgs.nixlore.dev>
References: <350361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350361/commits/10c92665ec389e283624196998f99f3fc29d715e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/lincolnloop/python-qrcode/blob/v8.0/CHANGES.rst
---
 .../python-modules/qrcode/default.nix         | 37 +++++++++++--------
 1 file changed, 21 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/qrcode/default.nix b/pkgs/development/python-modules/qrcode/default.nix
index e14d4ab416fc..5099900a29a1 100644
--- a/pkgs/development/python-modules/qrcode/default.nix
+++ b/pkgs/development/python-modules/qrcode/default.nix
@@ -2,42 +2,47 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  mock,
+  pythonAtLeast,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
   pillow,
   pypng,
+
+  # tests
+  mock,
   pytestCheckHook,
-  pythonAtLeast,
   qrcode,
-  setuptools,
   testers,
-  typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "qrcode";
-  version = "7.4.2";
+  version = "8.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-ndlpRUgn4Sfb2TaWsgdHI55tVA4IKTfJDxSslbMPWEU=";
+    hash = "sha256-AlzisVD3/kKW0Rbum61FWmZDq09ufc5UFhOkdYy840c=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [
-    typing-extensions
-    pypng
-    # imports pkg_resouces in console_scripts.py
-    setuptools
-  ];
-
-  optional-dependencies.pil = [ pillow ];
+  optional-dependencies = {
+    pil = [ pillow ];
+    png = [ pypng ];
+    all = [
+      pypng
+      pillow
+    ];
+  };
 
   nativeCheckInputs = [
     mock
     pytestCheckHook
-  ] ++ optional-dependencies.pil;
+  ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
   passthru.tests = {
     version = testers.testVersion {
