From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ark-pixel-font: dependencies update and fix
Date: Thu, 06 Jun 2024 09:35:56 +0000
Message-ID: <317143.r2101449180@nixpkgs.nixlore.dev>
In-Reply-To: <317143@nixpkgs.nixlore.dev>
References: <317143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317143#pullrequestreview-2101449180
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`unidata-blocks` is [failing](https://github.com/NixOS/nixpkgs/pull/317143/checks?check_run_id=25883040509)
```
Checking runtime dependencies for unidata_blocks-0.0.11-py3-none-any.whl
  - importlib-resources>=6.4.0 not satisfied by version 6.3.2
  - langcodes>=3.4.0 not satisfied by version 3.3.0
```
can try pythonRelaxDepsHook
```diff
diff --git a/pkgs/development/python-modules/unidata-blocks/default.nix b/pkgs/development/python-modules/unidata-blocks/default.nix
index bfec08bef886..25ea2a4af322 100644
--- a/pkgs/development/python-modules/unidata-blocks/default.nix
+++ b/pkgs/development/python-modules/unidata-blocks/default.nix
@@ -4,6 +4,7 @@
   fetchPypi,
   pythonOlder,
   pytestCheckHook,
+  pythonRelaxDepsHook,
   nix-update-script,
   hatchling,
   importlib-resources,
@@ -23,12 +24,18 @@ buildPythonPackage rec {
   };
 
   build-system = [ hatchling ];
+  nativeBuildInputs = [ pythonRelaxDepsHook ];
 
   dependencies = [
     importlib-resources
     langcodes
   ];
 
+  pythonRelaxDeps = [
+    "importlib-resources"
+    "langcodes"
+  ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "unidata_blocks" ];
```
