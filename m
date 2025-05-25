From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.contexttimer: unstable-2019-03-30 -> 2024-09-05
Date: Sun, 25 May 2025 22:39:56 +0000
Message-ID: <410914.r2866960741@nixpkgs.nixlore.dev>
In-Reply-To: <410914@nixpkgs.nixlore.dev>
References: <410914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410914#pullrequestreview-2866960741
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

small patch to fix the tests:

From https://docs.python.org/3/library/unittest.html:
> Changed in version 3.2: The method assertRegexpMatches() has been renamed to [assertRegex()](https://docs.python.org/3/library/unittest.html#unittest.TestCase.assertRegex).


```diff
diff --git a/pkgs/development/python-modules/contexttimer/default.nix b/pkgs/development/python-modules/contexttimer/default.nix
index becf04a8a49e..b224093107e5 100644
--- a/pkgs/development/python-modules/contexttimer/default.nix
+++ b/pkgs/development/python-modules/contexttimer/default.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   pythonOlder,
   setuptools,
+  mock,
+  pytestCheckHook
 }:
 
 buildPythonPackage {
@@ -22,7 +24,15 @@ buildPythonPackage {
 
   build-system = [ setuptools ];
 
-  doCheck = false; # AttributeError: 'ContextTimerTest' object has no attribute 'assertRegexpMatches'
+  preCheck = ''
+    substituteInPlace tests/test_timer.py \
+      --replace-fail "assertRegexpMatches" "assertRegex"
+  '';
+
+  nativeCheckInputs = [
+    mock
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "contexttimer" ];
 
```
