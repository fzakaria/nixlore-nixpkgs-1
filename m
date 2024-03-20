From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] marimo: init at 0.3.3
Date: Wed, 20 Mar 2024 13:44:58 +0000
Message-ID: <294793.r1948927032@nixpkgs.nixlore.dev>
In-Reply-To: <294793@nixpkgs.nixlore.dev>
References: <294793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294793#pullrequestreview-1948927032
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks good. there are tests that should be run so can add `pytestCheckHook`. `setuptools` is part of the buildsystem so should be in `build-system` (alias for nativeBuildInputs). should also add an import check. ( i moved propogatedBuildInputs into `dependancies` they are equivalent.  click to see diff.
```diff
diff --git a/pkgs/development/python-modules/marimo/default.nix b/pkgs/development/python-modules/marimo/default.nix
index b8a5d13474ff..d02f85896200 100644
--- a/pkgs/development/python-modules/marimo/default.nix
+++ b/pkgs/development/python-modules/marimo/default.nix
@@ -14,6 +14,7 @@
 , websockets
 , docutils
 , black
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
@@ -28,8 +29,11 @@ buildPythonPackage rec {
     hash = "sha256-l5QehU/LqEWb7ybKxace4sm6C9mcNlaHNOp55ExglpQ=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
     setuptools
+  ];
+
+  dependencies = [
     click
     jedi
     markdown
@@ -43,6 +47,14 @@ buildPythonPackage rec {
     black
   ];
 
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "marimo"
+  ];
+
   meta = with lib; {
     description = "A reactive Python notebook that's reproducible, git-friendly, and deployable as scripts or apps";
     homepage = "https://github.com/marimo-team/marimo";
```
