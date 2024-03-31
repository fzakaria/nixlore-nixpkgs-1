From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetryPlugins.poetry-plugin-poeblix: init at 0.10.0
Date: Sun, 31 Mar 2024 05:41:04 +0000
Message-ID: <295651.c2028564634@nixpkgs.nixlore.dev>
In-Reply-To: <295651@nixpkgs.nixlore.dev>
References: <295651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295651#issuecomment-2028564634
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave this a try since you don't seem to be making progress:
```diff
diff --git a/pkgs/tools/package-management/poetry/default.nix b/pkgs/tools/package-management/poetry/default.nix
index 415a2c0274d3..01745041f96b 100644
--- a/pkgs/tools/package-management/poetry/default.nix
+++ b/pkgs/tools/package-management/poetry/default.nix
@@ -27,10 +27,10 @@ let
   });
 
   plugins = ps: with ps; {
+    poeblix = callPackage ./plugins/poeblix.nix { };
     poetry-audit-plugin = callPackage ./plugins/poetry-audit-plugin.nix { };
     poetry-plugin-export = callPackage ./plugins/poetry-plugin-export.nix { };
     poetry-plugin-up = callPackage ./plugins/poetry-plugin-up.nix { };
-    poetry-plugin-poeblix = callPackage ./plugins/poetry-plugin-poeblix.nix { };
   };
 
   # selector is a function mapping pythonPackages to a list of plugins
diff --git a/pkgs/tools/package-management/poetry/plugins/poeblix.nix b/pkgs/tools/package-management/poetry/plugins/poeblix.nix
index 6e8cad3ef953..c73ca64d3a40 100644
--- a/pkgs/tools/package-management/poetry/plugins/poeblix.nix
+++ b/pkgs/tools/package-management/poetry/plugins/poeblix.nix
@@ -2,6 +2,9 @@
 , buildPythonPackage
 , fetchFromGitHub
 , poetry-core
+, poetry
+, pytestCheckHook
+, python
 }:
 
 buildPythonPackage rec {
@@ -17,19 +20,32 @@ buildPythonPackage rec {
   };
 
   postPatch = ''
-    sed -i '/poetry =/d' pyproject.toml
+    sed -i "/^addopts/d" pyproject.toml
   '';
 
-  nativeBuildInputs = [
+  build-system = [
     poetry-core
   ];
 
-  doCheck = false;
-  pythonImportsCheck = ["poeblix"];
+  buildInputs = [
+    poetry
+  ];
+
+  pythonImportsCheck = [ "poeblix" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pytestFlagsArray = [
+    "--pspec" "test_walkthrough.py"
+  ];
+
+  #doCheck = with python; isPy37 || isPy39;
 
   meta = with lib; {
     changelog = "https://github.com/spoorn/poeblix/releases/tag/${src.rev}";
-    description = "Poetry Plugin that adds various features that extend the poetry command such as building wheel files with locked dependencies, and validations of wheel/docker containers";
+    description = "Poetry plugin for building wheel files with locked dependencies and validating wheel/docker containers";
     license = licenses.mit;
     homepage = "https://github.com/spoorn/poeblix";
     maintainers = with maintainers; [ hennk ];
```
It didn't work so let's revert this change for now.
