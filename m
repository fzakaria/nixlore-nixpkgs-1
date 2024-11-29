From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python312Packages.ua-parser: 0.18.0 -> 1.0.0
Date: Fri, 29 Nov 2024 07:51:01 +0000
Message-ID: <360066.patch.6f9f58a7ada9@nixpkgs.nixlore.dev>
In-Reply-To: <360066@nixpkgs.nixlore.dev>
References: <360066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360066/commits/6f9f58a7ada9fe121c7bd2e0997c8706d3775276
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ua-parser/uap-python/compare/0.18.0...1.0.0
---
 .../python-modules/ua-parser/default.nix      | 43 ++++++++++++-------
 .../ua-parser/dont-fetch-submodule.patch      | 17 --------
 2 files changed, 27 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/development/python-modules/ua-parser/dont-fetch-submodule.patch

diff --git a/pkgs/development/python-modules/ua-parser/default.nix b/pkgs/development/python-modules/ua-parser/default.nix
index fa0dfffdf6b0..89cb811fbbab 100644
--- a/pkgs/development/python-modules/ua-parser/default.nix
+++ b/pkgs/development/python-modules/ua-parser/default.nix
@@ -2,42 +2,53 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  google-re2,
   pyyaml,
   pytestCheckHook,
+  setuptools,
+  setuptools-scm,
+  ua-parser-builtins,
+  ua-parser-rs,
 }:
 
 buildPythonPackage rec {
   pname = "ua-parser";
-  version = "0.18.0";
-
-  format = "setuptools";
+  version = "1.0.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ua-parser";
     repo = "uap-python";
-    rev = version;
+    rev = "refs/tags/${version}";
     fetchSubmodules = true;
-    hash = "sha256-GiuGPnyYL0HQ/J2OpDTD1/panZCuzKtD3mKW5op5lXA=";
+    hash = "sha256-byKtxmuYIsEYyuUmfnbLhfe7EKj0k7QGkK5HewiTiy4=";
   };
 
-  patches = [ ./dont-fetch-submodule.patch ];
+  build-system = [
+    pyyaml
+    setuptools
+    setuptools-scm
+  ];
 
-  nativeBuildInputs = [ pyyaml ];
+  dependencies = [
+    ua-parser-builtins
+  ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  optional-dependencies = {
+    yaml = [ pyyaml ];
+    re2 = [ google-re2 ];
+    regex = [ ua-parser-rs ];
+  };
 
-  preCheck = ''
-    # import from $out
-    rm ua_parser/__init__.py
-  '';
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "ua_parser" ];
 
-  meta = with lib; {
+  meta = {
+    changelog = "https://github.com/ua-parser/uap-python/releases/tag/${lib.removePrefix "refs/tags/" src.rev}";
     description = "Python implementation of the UA Parser";
     homepage = "https://github.com/ua-parser/uap-python";
-    license = licenses.asl20;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ dotlambda ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dotlambda ];
   };
 }
diff --git a/pkgs/development/python-modules/ua-parser/dont-fetch-submodule.patch b/pkgs/development/python-modules/ua-parser/dont-fetch-submodule.patch
deleted file mode 100644
index fa0cfdeabf32..000000000000
--- a/pkgs/development/python-modules/ua-parser/dont-fetch-submodule.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/setup.py b/setup.py
-index a976eee..6919795 100644
---- a/setup.py
-+++ b/setup.py
-@@ -64,12 +64,6 @@ class build_regexes(Command):
- 
-     def run(self):
-         work_path = self.work_path
--        if not os.path.exists(os.path.join(work_path, ".git")):
--            return
--
--        log.info("initializing git submodules")
--        check_output(["git", "submodule", "init"], cwd=work_path)
--        check_output(["git", "submodule", "update"], cwd=work_path)
- 
-         yaml_src = os.path.join(work_path, "uap-core", "regexes.yaml")
-         if not os.path.exists(yaml_src):
