From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.bx-py-utils: 98 -> 108
Date: Wed, 26 Mar 2025 23:56:45 +0000
Message-ID: <393550.patch.444bb18acba0@nixpkgs.nixlore.dev>
In-Reply-To: <393550@nixpkgs.nixlore.dev>
References: <393550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393550/commits/444bb18acba08afa0f23ff9d889bb8ba98041e32
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/boxine/bx_py_utils/compare/refs/tags/v98...v108

Changelog: https://github.com/boxine/bx_py_utils/releases/tag/v108
---
 .../python-modules/bx-py-utils/default.nix         | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bx-py-utils/default.nix b/pkgs/development/python-modules/bx-py-utils/default.nix
index 45ac1d45af95..7c1a7c3a848f 100644
--- a/pkgs/development/python-modules/bx-py-utils/default.nix
+++ b/pkgs/development/python-modules/bx-py-utils/default.nix
@@ -7,7 +7,10 @@
   setuptools-scm,
   beautifulsoup4,
   boto3,
+  freezegun,
   lxml,
+  openpyxl,
+  parameterized,
   pdoc,
   pytestCheckHook,
   requests-mock,
@@ -16,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "bx-py-utils";
-  version = "98";
+  version = "108";
 
   disabled = pythonOlder "3.10";
 
@@ -26,7 +29,7 @@ buildPythonPackage rec {
     owner = "boxine";
     repo = "bx_py_utils";
     tag = "v${version}";
-    hash = "sha256-VJ4510HLTqdRfeUEe2srT8+W9AaRpi+Mm6srZOOp0fc=";
+    hash = "sha256-VMGP5yl+7kiZ3Ww4ESJPHABDCMZG1VsVDgVoLnGU5r4=";
   };
 
   postPatch = ''
@@ -59,7 +62,10 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     beautifulsoup4
     boto3
+    freezegun
     lxml
+    openpyxl
+    parameterized
     pdoc
     pytestCheckHook
     requests-mock
@@ -82,9 +88,9 @@ buildPythonPackage rec {
 
   meta = {
     description = "Various Python utility functions";
-    mainProgram = "publish";
+    mainProgram = "bx_py_utils";
     homepage = "https://github.com/boxine/bx_py_utils";
-    changelog = "https://github.com/boxine/bx_py_utils/releases/tag/v${version}";
+    changelog = "https://github.com/boxine/bx_py_utils/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
