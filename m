From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dooit
Date: Sat, 27 Jul 2024 22:12:50 +0000
Message-ID: <330380.c2254267594@nixpkgs.nixlore.dev>
In-Reply-To: <330380@nixpkgs.nixlore.dev>
References: <330380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330380#issuecomment-2254267594
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That one seems to be relatively simple too
(fabaff had upstream pr - https://github.com/tree-sitter/py-tree-sitter/pull/214 replacing `distutils` with `setuptools`).
So something like this makes it build with python 3.12:

tree-sitter0_21 patch
```diff
diff --git a/pkgs/development/python-modules/tree-sitter0_21/default.nix b/pkgs/development/python-modules
index 665f7d6b56ce..76eaee6b0cba 100644
--- a/pkgs/development/python-modules/tree-sitter0_21/default.nix
+++ b/pkgs/development/python-modules/tree-sitter0_21/default.nix
@@ -4,8 +4,8 @@
   fetchFromGitHub,
   pytestCheckHook,
   pythonOlder,
-  pythonAtLeast,
   setuptools,
+  fetchpatch2,
 }:

 buildPythonPackage rec {
@@ -13,8 +13,7 @@ buildPythonPackage rec {
   version = "0.21.3";
   pyproject = true;

-  # https://github.com/tree-sitter/py-tree-sitter/issues/209
-  disabled = pythonAtLeast "3.12" || pythonOlder "3.7";
+  disabled = pythonOlder "3.7";

   src = fetchFromGitHub {
     owner = "tree-sitter";
@@ -24,10 +23,20 @@ buildPythonPackage rec {
     fetchSubmodules = true;
   };

+  # https://github.com/tree-sitter/py-tree-sitter/pull/214
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/tree-sitter/py-tree-sitter/commit/80d3cae493c4a47e49cc1d2ebab0a8eaf7617825.patch?full_index=1";
+      hash = "sha256-RqZGdUwfX04ICHZNvPbWZiuNI15RPlJkVfW17k6V7iA=";
+    })
+  ];
+
   build-system = [ setuptools ];

   nativeCheckInputs = [ pytestCheckHook ];

+  dependencies = [ setuptools ];
+
   pythonImportsCheck = [ "tree_sitter" ];

   preCheck = ''
```
It was not accepted upstream, but they fully changed these parts around v0.23 so there is no `distutils` used anymore.
I am not sure if `tree-sitter0_21` needs to be in this pinned state building with only python 3.11 for some reason.
