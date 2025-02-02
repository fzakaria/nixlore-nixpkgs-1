From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pyasynchat: fix tests
Date: Sun, 02 Feb 2025 11:51:05 +0000
Message-ID: <378792.patch.f1319f5f0777@nixpkgs.nixlore.dev>
In-Reply-To: <378792@nixpkgs.nixlore.dev>
References: <378792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378792/commits/f1319f5f0777efa18b92bbf860648fc10ef9a066
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Used methods added in Python 3.11.
---
 .../python-modules/pyasynchat/default.nix            | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/pyasynchat/default.nix b/pkgs/development/python-modules/pyasynchat/default.nix
index 2472b2ef68b6..b8f7cd764133 100644
--- a/pkgs/development/python-modules/pyasynchat/default.nix
+++ b/pkgs/development/python-modules/pyasynchat/default.nix
@@ -5,6 +5,7 @@
   setuptools,
   pyasyncore,
   pytestCheckHook,
+  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -29,6 +30,17 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  preCheck =
+    if (pythonOlder "3.11") then
+      ''
+        substituteInPlace tests/test_asynchat.py \
+          --replace-fail "asynchat = warnings_helper.import_deprecated('asynchat')" 'import asynchat' \
+          --replace-fail "asyncore = warnings_helper.import_deprecated('asyncore')" 'import asyncore' \
+          --replace-fail 'support.requires_working_socket(module=True)' ""
+      ''
+    else
+      null;
+
   pythonImportsCheck = [
     "asynchat"
   ];
