From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] python312Packages.ipywidgets: 8.1.3 -> 8.1.5
Date: Sun, 01 Sep 2024 03:02:56 +0000
Message-ID: <338730.patch.2cf7c7fd9ea0@nixpkgs.nixlore.dev>
In-Reply-To: <338730@nixpkgs.nixlore.dev>
References: <338730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338730/commits/2cf7c7fd9ea044cb25d4cd73c73d10a44dde0347
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ipywidgets/default.nix        | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/ipywidgets/default.nix b/pkgs/development/python-modules/ipywidgets/default.nix
index 8c985163653b..e21b5ac8bbf0 100644
--- a/pkgs/development/python-modules/ipywidgets/default.nix
+++ b/pkgs/development/python-modules/ipywidgets/default.nix
@@ -2,14 +2,13 @@
   buildPythonPackage,
   fetchPypi,
   setuptools,
-  wheel,
   comm,
   ipykernel,
   ipython,
   jsonschema,
   jupyterlab-widgets,
   lib,
-  pytest7CheckHook,
+  pytestCheckHook,
   pytz,
   traitlets,
   widgetsnbextension,
@@ -17,20 +16,17 @@
 
 buildPythonPackage rec {
   pname = "ipywidgets";
-  version = "8.1.3";
+  version = "8.1.5";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-9fnuquCCsYI86erCV1JylS9A10iJOXKVbcCXAKY5LZw=";
+    hash = "sha256-hw5DsaNWVqgMGMlQO78tFoAtsctIfuxvqyfWgzgd3hc=";
   };
 
-  nativeBuildInputs = [
-    setuptools
-    wheel
-  ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     comm
     ipython
     jupyterlab-widgets
@@ -41,7 +37,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     ipykernel
     jsonschema
-    pytest7CheckHook
+    pytestCheckHook
     pytz
   ];
 
