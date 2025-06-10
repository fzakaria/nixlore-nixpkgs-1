From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yamlfix: 1.16.0 -> 1.16.1
Date: Tue, 10 Jun 2025 22:22:22 +0000
Message-ID: <414161.c2960713756@nixpkgs.nixlore.dev>
In-Reply-To: <414161@nixpkgs.nixlore.dev>
References: <414161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414161#issuecomment-2960713756
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/development/python-modules/yamlfix/default.nix b/pkgs/development/python-modules/yamlfix/default.nix
index b91cb7bb5b11..b11e90cff42a 100644
--- a/pkgs/development/python-modules/yamlfix/default.nix
+++ b/pkgs/development/python-modules/yamlfix/default.nix
@@ -11,6 +11,7 @@
   pythonOlder,
   ruyaml,
   setuptools,
+  writableTmpDirAsHomeHook,
 }:
 let
   maison143 = maison.overridePythonAttrs (old: rec {
@@ -26,7 +27,7 @@ in
 
 buildPythonPackage rec {
   pname = "yamlfix";
-  version = "1.16.0";
+  version = "1.16.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -35,9 +36,13 @@ buildPythonPackage rec {
     owner = "lyz-code";
     repo = "yamlfix";
     tag = version;
-    hash = "sha256-nadyBIzXHbWm0QvympRaYU38tuPJ3TPJg8EbvVv+4L0=";
+    hash = "sha256-RRpU6cxb3a3g6RrJbUCxY7YC87HHbGkhOFtE3hf8HdA=";
   };
 
+  pythonRelaxDeps = [
+    "maison"
+  ];
+
   build-system = [
     setuptools
     pdm-backend
@@ -53,12 +58,9 @@ buildPythonPackage rec {
     pytest-freezegun
     pytest-xdist
     pytestCheckHook
+    writableTmpDirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   pythonImportsCheck = [ "yamlfix" ];
 
   pytestFlagsArray = [
@@ -66,11 +68,12 @@ buildPythonPackage rec {
     "ignore::DeprecationWarning"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Python YAML formatter that keeps your comments";
     homepage = "https://github.com/lyz-code/yamlfix";
     changelog = "https://github.com/lyz-code/yamlfix/blob/${version}/CHANGELOG.md";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ koozz ];
+    mainProgram = "yamlfix";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ koozz ];
   };
 }
```

This works for me, without having to downgrade maison or disabling tests.
