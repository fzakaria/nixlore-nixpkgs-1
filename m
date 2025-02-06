From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mike: unstable-2023-05-06 -> 2.1.3
Date: Thu, 06 Feb 2025 13:59:17 +0000
Message-ID: <379843.patch.08f597d324b1@nixpkgs.nixlore.dev>
In-Reply-To: <379843@nixpkgs.nixlore.dev>
References: <379843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379843/commits/08f597d324b1fb72a8d3dc384cb50d8ba56f034f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6166a6667376e4c74466365adb93c06b4d8a822b)
---
 pkgs/by-name/mi/mike/package.nix              |  1 +
 .../python-modules/mike/default.nix           | 67 ++++++++++++-------
 2 files changed, 45 insertions(+), 23 deletions(-)
 create mode 100644 pkgs/by-name/mi/mike/package.nix

diff --git a/pkgs/by-name/mi/mike/package.nix b/pkgs/by-name/mi/mike/package.nix
new file mode 100644
index 000000000000..797026bcfcd4
--- /dev/null
+++ b/pkgs/by-name/mi/mike/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: with python3Packages; toPythonApplication mike
diff --git a/pkgs/development/python-modules/mike/default.nix b/pkgs/development/python-modules/mike/default.nix
index 934c77440529..0d23235e09ad 100644
--- a/pkgs/development/python-modules/mike/default.nix
+++ b/pkgs/development/python-modules/mike/default.nix
@@ -2,59 +2,80 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  git,
+  setuptools,
   importlib-metadata,
   importlib-resources,
   jinja2,
   mkdocs,
-  pythonOlder,
+  pyparsing,
   pyyaml,
-  unittestCheckHook,
+  pyyaml-env-tag,
   verspec,
+  versionCheckHook,
+  pytestCheckHook,
+  git,
+  shtab,
+  stdenv,
 }:
 
 buildPythonPackage rec {
   pname = "mike";
-  version = "unstable-2023-05-06";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
+  version = "2.1.3";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jimporter";
-    repo = pname;
-    rev = "300593c338b18f61f604d18457c351e166318020";
-    hash = "sha256-Sjj2275IJDtLjG6uO9h4FbgxXTMgqD8c/rJj6iOxfuI=";
+    repo = "mike";
+    tag = "v${version}";
+    hash = "sha256-eGUkYcPTrXwsZPqyDgHJlEFXzhMnenoZsjeHVGO/9WU=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     importlib-metadata
     importlib-resources
     jinja2
     mkdocs
+    pyparsing
     pyyaml
+    pyyaml-env-tag
     verspec
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
+    pytestCheckHook
     git
-    unittestCheckHook
+    mkdocs
+    shtab
   ];
 
-  preCheck = ''
-    export PATH=$out/bin:$PATH
-  '';
-
-  # Difficult to setup
-  doCheck = false;
+  preCheck =
+    ''
+      export PATH=$out/bin:$PATH
+    ''
+    # "stat" on darwin results in "not permitted" instead of "does not exists"
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace test/unit/test_git_utils.py \
+        --replace-fail "/home/nonexist" "$(mktemp -d)"
+    '';
 
   pythonImportsCheck = [ "mike" ];
 
-  meta = with lib; {
-    description = "Manage multiple versions of your MkDocs-powered documentation";
-    mainProgram = "mike";
+  meta = {
+    description = "Manage multiple versions of your MkDocs-powered documentation via Git";
     homepage = "https://github.com/jimporter/mike";
-    license = licenses.bsd3;
-    maintainers = [ ];
+    changelog = "https://github.com/jimporter/mike/blob/v${version}/CHANGES.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ marcel ];
+    mainProgram = "mike";
   };
 }
