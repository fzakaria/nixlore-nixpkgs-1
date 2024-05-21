From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.outcome: format with nixfmt
Date: Tue, 21 May 2024 18:34:17 +0000
Message-ID: <313453.patch.987df11d0ae9@nixpkgs.nixlore.dev>
In-Reply-To: <313453@nixpkgs.nixlore.dev>
References: <313453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313453/commits/987df11d0ae9ec492f9c466014c5361b5fd3f5bf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/outcome/default.nix        | 30 +++++++++----------
 1 file changed, 14 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/outcome/default.nix b/pkgs/development/python-modules/outcome/default.nix
index b5c0b4ba1b9b..6d0c0f5f2d40 100644
--- a/pkgs/development/python-modules/outcome/default.nix
+++ b/pkgs/development/python-modules/outcome/default.nix
@@ -1,9 +1,10 @@
-{ lib
-, attrs
-, buildPythonPackage
-, fetchPypi
-, pythonOlder
-, setuptools
+{
+  lib,
+  attrs,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
@@ -18,26 +19,23 @@ buildPythonPackage rec {
     hash = "sha256-nc8C5l8pcbgAR7N3Ro5yomjhXArzzxI45v8U9/kRQ7g=";
   };
 
-  build-system = [
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
-  dependencies = [
-    attrs
-  ];
+  dependencies = [ attrs ];
 
   # Has a test dependency on trio, which depends on outcome.
   doCheck = false;
 
-  pythonImportsCheck = [
-    "outcome"
-  ];
+  pythonImportsCheck = [ "outcome" ];
 
   meta = {
     description = "Capture the outcome of Python function calls";
     homepage = "https://github.com/python-trio/outcome";
     changelog = "https://github.com/python-trio/outcome/releases/tag/v${version}";
-    license = with lib.licenses; [ mit asl20 ];
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
     maintainers = with lib.maintainers; [ catern ];
   };
 }
