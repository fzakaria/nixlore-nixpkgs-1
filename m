From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nbqa: update dependencies
Date: Sun, 22 Sep 2024 01:44:02 +0000
Message-ID: <343632.patch.26bfa2c7f2a3@nixpkgs.nixlore.dev>
In-Reply-To: <343632@nixpkgs.nixlore.dev>
References: <343632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343632/commits/26bfa2c7f2a3801a17a13986105842f42ea90172
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nb/nbqa/package.nix | 56 +++++++++++++-------------------
 1 file changed, 23 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/nb/nbqa/package.nix b/pkgs/by-name/nb/nbqa/package.nix
index f4b1a8fdf527..1c09784febbd 100644
--- a/pkgs/by-name/nb/nbqa/package.nix
+++ b/pkgs/by-name/nb/nbqa/package.nix
@@ -4,8 +4,6 @@
   fetchFromGitHub,
 
   # optional-dependencies
-  black,
-  blacken-docs,
   ruff,
 
   # passthru
@@ -28,27 +26,27 @@ python3.pkgs.buildPythonApplication rec {
     setuptools
   ];
 
-  passthru.optional-dependencies = {
-    black = [ black ];
-    blacken-docs = [ blacken-docs ];
-    flake8 = [ python3.pkgs.flake8 ];
-    isort = [ python3.pkgs.isort ];
-    jupytext = [ python3.pkgs.jupytext ];
-    mypy = [ python3.pkgs.mypy ];
-    pylint = [ python3.pkgs.pylint ];
-    pyupgrade = [ python3.pkgs.pyupgrade ];
-    ruff = [ ruff ];
-  };
+  optional-dependencies.toolchain =
+    (with python3.pkgs; [
+      black
+      blacken-docs
+      flake8
+      isort
+      jupytext
+      mypy
+      pylint
+      pyupgrade
+    ])
+    ++ [
+      ruff
+    ];
 
-  dependencies =
-    with python3.pkgs;
-    [
-      autopep8
-      ipython
-      tokenize-rt
-      tomli
-    ]
-    ++ builtins.attrValues passthru.optional-dependencies;
+  dependencies = with python3.pkgs; [
+    autopep8
+    ipython
+    tokenize-rt
+    tomli
+  ];
 
   postPatch = ''
     # Force using the Ruff executable rather than the Python package
@@ -61,24 +59,16 @@ python3.pkgs.buildPythonApplication rec {
   '';
 
   nativeCheckInputs =
-    [
-      black
-      ruff
-    ]
-    ++ (with python3.pkgs; [
+    (with python3.pkgs; [
       autoflake
       distutils
-      flake8
-      isort
-      jupytext
       mdformat
       pre-commit-hooks
       pydocstyle
-      pylint
       pytestCheckHook
-      pyupgrade
       yapf
-    ]);
+    ])
+    ++ lib.flatten (lib.attrValues optional-dependencies);
 
   disabledTests = [
     # Test data not found
