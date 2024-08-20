From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.craft-application: unpin pygit2
Date: Tue, 20 Aug 2024 07:28:10 +0000
Message-ID: <335906.c2298160443@nixpkgs.nixlore.dev>
In-Reply-To: <335906@nixpkgs.nixlore.dev>
References: <335906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335906#issuecomment-2298160443
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @dotlambda! This doesn't seem to build, though I don't think that's because of this patch. It seems that `craft-parts` was also updated in such a way that it's now marked broken.

I can make the builds succeed with the following patch:

```diff
diff --git a/pkgs/development/python-modules/craft-application/default.nix b/pkgs/development/python-modules/craft-application/default.nix
index 04c488586c9e..a8944f6ac93a 100644
--- a/pkgs/development/python-modules/craft-application/default.nix
+++ b/pkgs/development/python-modules/craft-application/default.nix
@@ -2,27 +2,35 @@
   lib,
   stdenv,
   buildPythonPackage,
-  craft-archives,
-  craft-cli,
-  craft-grammar,
-  craft-parts,
-  craft-providers,
   fetchFromGitHub,
   git,
-  hypothesis,
   nix-update-script,
-  pydantic-yaml,
-  pyfakefs,
-  pygit2,
-  pytest-check,
-  pytest-mock,
-  pytestCheckHook,
+  python3,
   pythonOlder,
-  pyyaml,
-  responses,
-  setuptools-scm,
-  snap-helpers,
 }:
+let
+  python = python3.override {
+    self = python;
+    packageOverrides = self: super: {
+      pydantic-yaml = super.pydantic-yaml.overridePythonAttrs (old: rec {
+        version = "0.11.2";
+        src = fetchFromGitHub {
+          owner = "NowanIlfideme";
+          repo = "pydantic-yaml";
+          rev = "refs/tags/v${version}";
+          hash = "sha256-AeUyVav0/k4Fz69Qizn4hcJKoi/CDR9eUan/nJhWsDY=";
+        };
+        dependencies = with self; [
+          deprecated
+          importlib-metadata
+          pydantic_1
+          ruamel-yaml
+          types-deprecated
+        ];
+      });
+    };
+  };
+in
 
 buildPythonPackage rec {
   pname = "craft-application";
@@ -43,14 +51,14 @@ buildPythonPackage rec {
       --replace-fail "setuptools==70.1.0" "setuptools"
   '';
 
-  build-system = [ setuptools-scm ];
+  build-system = with python.pkgs; [ setuptools-scm ];
 
   pythonRelaxDeps = [
     "pygit2"
     "requests"
   ];
 
-  dependencies = [
+  dependencies = with python.pkgs; [
     craft-archives
     craft-cli
     craft-grammar
@@ -62,7 +70,7 @@ buildPythonPackage rec {
     snap-helpers
   ];
 
-  nativeCheckInputs = [
+  nativeCheckInputs = with python.pkgs; [
     git
     hypothesis
     pyfakefs
diff --git a/pkgs/development/python-modules/craft-parts/default.nix b/pkgs/development/python-modules/craft-parts/default.nix
index 2ad66a7d4a75..f14d20c7e725 100644
--- a/pkgs/development/python-modules/craft-parts/default.nix
+++ b/pkgs/development/python-modules/craft-parts/default.nix
@@ -1,28 +1,36 @@
 {
-  lib,
   buildPythonPackage,
   fetchFromGitHub,
-  nix-update-script,
-  overrides,
-  pydantic_1,
-  pydantic-yaml,
-  pyxdg,
-  pyyaml,
-  requests,
-  requests-unixsocket,
-  urllib3,
-  pytestCheckHook,
-  pytest-check,
-  pytest-mock,
-  pytest-subprocess,
-  requests-mock,
-  hypothesis,
   git,
+  lib,
+  nix-update-script,
+  python3,
   squashfsTools,
-  setuptools-scm,
   stdenv,
 }:
-
+let
+  python = python3.override {
+    self = python;
+    packageOverrides = self: super: {
+      pydantic-yaml = super.pydantic-yaml.overridePythonAttrs (old: rec {
+        version = "0.11.2";
+        src = fetchFromGitHub {
+          owner = "NowanIlfideme";
+          repo = "pydantic-yaml";
+          rev = "refs/tags/v${version}";
+          hash = "sha256-AeUyVav0/k4Fz69Qizn4hcJKoi/CDR9eUan/nJhWsDY=";
+        };
+        dependencies = with self; [
+          deprecated
+          importlib-metadata
+          pydantic_1
+          ruamel-yaml
+          types-deprecated
+        ];
+      });
+    };
+  };
+in
 buildPythonPackage rec {
   pname = "craft-parts";
   version = "1.33.0";
@@ -38,14 +46,15 @@ buildPythonPackage rec {
 
   patches = [ ./bash-path.patch ];
 
-  build-system = [ setuptools-scm ];
+  build-system = with python.pkgs; [ setuptools-scm ];
 
   pythonRelaxDeps = [
+    "pydantic-yaml"
     "requests"
     "urllib3"
   ];
 
-  dependencies = [
+  dependencies = with python.pkgs; [
     overrides
     pydantic_1
     pydantic-yaml
@@ -58,7 +67,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "craft_parts" ];
 
-  nativeCheckInputs = [
+  nativeCheckInputs = with python.pkgs; [
     git
     hypothesis
     pytest-check
@@ -105,7 +114,7 @@ buildPythonPackage rec {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    broken = lib.versionAtLeast pydantic-yaml.version "1";
+    broken = lib.versionAtLeast python.pkgs.pydantic-yaml.version "1";
     description = "Software artifact parts builder from Canonical";
     homepage = "https://github.com/canonical/craft-parts";
     changelog = "https://github.com/canonical/craft-parts/releases/tag/${version}";
```

Happy to push to this PR with a couple of commits if you'd like, or perhaps there is a better solution I'm missing?

(Thankfully, the crafts are pretty close to moving to pydantic >= 2, which will stop a lot of the version shenanigans)
