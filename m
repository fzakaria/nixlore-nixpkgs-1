From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python: automate pythonRelaxDepsHook
Date: Thu, 13 Jun 2024 01:16:15 +0000
Message-ID: <319432.patch.dcbea14e571d@nixpkgs.nixlore.dev>
In-Reply-To: <319432@nixpkgs.nixlore.dev>
References: <319432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319432/commits/dcbea14e571d9762bc34a616bafeb1c7c31378b3
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/mk-python-derivation.nix       | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 4c45d9603be8..b6a6166236de 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -17,6 +17,7 @@
 , pythonImportsCheckHook
 , pythonNamespacesHook
 , pythonOutputDistHook
+, pythonRelaxDepsHook
 , pythonRemoveBinBytecodeHook
 , pythonRemoveTestsDirHook
 , pythonRuntimeDepsCheckHook
@@ -213,8 +214,12 @@ let
 
   isBootstrapPackage = isBootstrapInstallPackage || isBootstrapPackage' (attrs.pname or null);
 
+  isNonEmptyList = v: builtins.isList v && builtins.length v > 0;
+
   isSetuptoolsDependency = isSetuptoolsDependency' (attrs.pname or null);
 
+  isTrue = v: builtins.isBool v && v;
+
   passthru =
     attrs.passthru or { }
     // {
@@ -290,6 +295,11 @@ let
     ] ++ optionals (python.pythonAtLeast "3.3") [
       # Optionally enforce PEP420 for python3
       pythonNamespacesHook
+    ] ++ lib.optionals (
+      isTrue (attrs.pythonRelaxDeps or false) || isNonEmptyList (attrs.pythonRelaxDeps or []) ||
+      isTrue (attrs.pythonRemoveDeps or false) || isNonEmptyList (attrs.pythonRemoveDeps or [])
+    ) [
+      pythonRelaxDepsHook
     ] ++ optionals withDistOutput [
       pythonOutputDistHook
     ] ++ nativeBuildInputs ++ build-system;
