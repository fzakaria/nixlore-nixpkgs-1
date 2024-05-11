From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.optree: init 0.11.0
Date: Sat, 11 May 2024 05:00:41 +0000
Message-ID: <310624.r2051076740@nixpkgs.nixlore.dev>
In-Reply-To: <310624@nixpkgs.nixlore.dev>
References: <310624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310624#pullrequestreview-2051076740
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good. some minor comments. can use `dontUseCmakeConfigure = true;` and remove the `buildPhase`. should enable tests as well.

suggested-chages.diff
```diff
diff --git a/pkgs/development/python-modules/optree/default.nix b/pkgs/development/python-modules/optree/default.nix
index 3f4e82d58e95..89bdd31a2b4d 100644
--- a/pkgs/development/python-modules/optree/default.nix
+++ b/pkgs/development/python-modules/optree/default.nix
@@ -7,12 +7,13 @@
 , setuptools
 , typing-extensions
 , pybind11
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "optree";
   version = "0.11.0";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -23,10 +24,7 @@ buildPythonPackage rec {
     hash = "sha256-VnnnEoXkYJO+S7baH+JZvsW18Tk3TiY9+Cd230OlZWo=";
   };
 
-  buildPhase = ''
-    cd ..
-    pypaBuildPhase
-  '';
+  dontUseCmakeConfigure = true;
 
   propagatedBuildInputs = [
     typing-extensions
@@ -39,9 +37,21 @@ buildPythonPackage rec {
   pythonImportsCheck = [
     "optree"
   ];
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+  # prevent import failures from pytest
+  preCheck = ''
+    rm -r optree
+  '';
+  disabledTests = [
+    # add reason why test fails
+    "test_treespec_pickle_missing_registration"
+  ];
 
   meta = with lib; {
     homepage = "https://github.com/metaopt/optree";
+    changelog = "https://github.com/metaopt/optree/releases/tag/v${version}";
     description = "Optimized PyTree Utilities";
     maintainers = with maintainers; [ pandapip1 ];
     license = licenses.asl20;
```
