From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.gipc: format with nixfmt
Date: Sat, 04 May 2024 08:08:56 +0000
Message-ID: <309002.patch.0f3bf95b8d00@nixpkgs.nixlore.dev>
In-Reply-To: <309002@nixpkgs.nixlore.dev>
References: <309002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309002/commits/0f3bf95b8d003f3ab9e7684691fa8f432434364c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gipc/default.nix           | 54 ++++++++-----------
 1 file changed, 23 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/python-modules/gipc/default.nix b/pkgs/development/python-modules/gipc/default.nix
index efa665ac70ea..7a0529cc89af 100644
--- a/pkgs/development/python-modules/gipc/default.nix
+++ b/pkgs/development/python-modules/gipc/default.nix
@@ -1,10 +1,11 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, gevent
-, pytestCheckHook
-, pythonOlder
-, setuptools
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  gevent,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
@@ -26,39 +27,30 @@ buildPythonPackage rec {
       --replace-fail "gevent>=1.5,<=23.9.1" "gevent>=1.5"
   '';
 
-  build-system = [
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
-  dependencies = [
-    gevent
-  ];
+  dependencies = [ gevent ];
 
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
-  pythonImportsCheck = [
-    "gipc"
-  ];
+  pythonImportsCheck = [ "gipc" ];
 
   disabledTests = [
-    # 
-    "test_singlemsg"
-    "test_singlemsg"
+    # AttributeError
     "test_all_handles_length"
-    "test_write_closewrite_read"
+    "test_child"
+    "test_closeread"
+    "test_closewrite"
+    "test_early_readchild_exit"
     "test_handlecount"
-    "test_twochannels_singlemsg"
+    "test_handler"
     "test_onewriter"
-    "test_twowriters"
-    "test_twoclose"
-    "test_closewrite"
-    "test_closeread"
     "test_readclose"
-    "test_child"
-    "test_handler"
-    "test_early_readchild_exit"
+    "test_singlemsg"
+    "test_twochannels_singlemsg"
+    "test_twoclose"
+    "test_twowriters"
+    "test_write_closewrite_read"
   ];
 
   meta = with lib; {
