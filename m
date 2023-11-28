From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python311Packages.gentools: adjust inputs
Date: Tue, 28 Nov 2023 14:02:52 +0000
Message-ID: <270644.patch.3cc5e9a9b92c@nixpkgs.nixlore.dev>
In-Reply-To: <270644@nixpkgs.nixlore.dev>
References: <270644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270644/commits/3cc5e9a9b92cbc9208e5be1eecfa2b249dae7fbb
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- disable on unsupported Python releases

(cherry picked from commit f3c44905d8f10582ca81dfff509705e3c961c796)
---
 .../python-modules/gentools/default.nix       | 23 ++++++++++++-------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/gentools/default.nix b/pkgs/development/python-modules/gentools/default.nix
index 8fbf4a788fe9..6d2ae215eafa 100644
--- a/pkgs/development/python-modules/gentools/default.nix
+++ b/pkgs/development/python-modules/gentools/default.nix
@@ -1,11 +1,10 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, importlib-metadata
 , poetry-core
 , pytestCheckHook
 , pythonOlder
-, typing ? null
-, funcsigs ? null
 }:
 
 buildPythonPackage rec {
@@ -13,6 +12,8 @@ buildPythonPackage rec {
   version = "1.2.1";
   pyproject = true;
 
+  disabled = pythonOlder "3.7";
+
   src = fetchFromGitHub {
     owner = "ariebovenberg";
     repo = "gentools";
@@ -20,15 +21,21 @@ buildPythonPackage rec {
     hash = "sha256-RBUIji3FOIRjfp4t7zBAVSeiWaYufz4ID8nTWmhDkf8=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  nativeBuildInputs = [
+    poetry-core
+  ];
 
-  propagatedBuildInputs =
-    lib.optionals (pythonOlder "3.5") [ typing ] ++
-    lib.optionals (pythonOlder "3.4") [ funcsigs ];
+  propagatedBuildInputs = lib.optionals (pythonOlder "3.8") [
+    importlib-metadata
+  ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
 
-  pythonImportCheck = [ "gentools" ];
+  pythonImportCheck = [
+    "gentools"
+  ];
 
   meta = with lib; {
     description = "Tools for generators, generator functions, and generator-based coroutines";
