From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.lox: init at 0.12.0
Date: Wed, 31 Jul 2024 11:52:22 +0000
Message-ID: <331174.c2260341566@nixpkgs.nixlore.dev>
In-Reply-To: <331174@nixpkgs.nixlore.dev>
References: <331174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331174#issuecomment-2260341566
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave a try and I got something different, though I don't know which one is best to use.

```diff
diff --git a/pkgs/development/python-modules/lox/default.nix b/pkgs/development/python-modules/lox/default.nix
index 02e58f703370..7f81c0cfc5d5 100644
--- a/pkgs/development/python-modules/lox/default.nix
+++ b/pkgs/development/python-modules/lox/default.nix
@@ -3,8 +3,10 @@
   fetchFromGitHub,
   lib,
 
+  setuptools,
+  setuptools-scm,
   pathos,
-  pip,
+  sphinx_rtd_theme,
   pytestCheckHook,
   pytest-benchmark,
   pytest-mock,
@@ -15,6 +17,7 @@
 buildPythonPackage rec {
   pname = "lox";
   version = "0.12.0";
+  format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "BrianPugh";
@@ -23,9 +26,15 @@ buildPythonPackage rec {
     hash = "sha256-Iv3ZdfsvFLU6lhlH1n+eQ+KIrXESsnC1S2lVFnKFV08=";
   };
 
-  propagatedBuildInputs = [ pathos ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
-  buildInputs = [ pip ];
+  dependencies = [
+    pathos
+    sphinx_rtd_theme
+  ];
 
   checkInputs = [
     pytestCheckHook
-- 
2.45.2
```
