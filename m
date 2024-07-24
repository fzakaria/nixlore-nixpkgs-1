From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] python312Packages.pydantic-yaml: rename from pydantic-yaml-0
Date: Wed, 24 Jul 2024 14:33:49 +0000
Message-ID: <329667.patch.80056a63dae1@nixpkgs.nixlore.dev>
In-Reply-To: <329667@nixpkgs.nixlore.dev>
References: <329667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329667/commits/80056a63dae1077a29c6b767df099379ea1d57ab
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../craft-application-1/default.nix           |  4 +-
 .../craft-application/default.nix             |  4 +-
 .../python-modules/craft-parts/default.nix    |  4 +-
 .../pydantic-yaml-0/default.nix               | 64 -------------------
 .../python-modules/pydantic-yaml/default.nix  | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +-
 6 files changed, 71 insertions(+), 71 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pydantic-yaml-0/default.nix
 create mode 100644 pkgs/development/python-modules/pydantic-yaml/default.nix

diff --git a/pkgs/development/python-modules/craft-application-1/default.nix b/pkgs/development/python-modules/craft-application-1/default.nix
index e47e502e09f2..32d3c0d521ac 100644
--- a/pkgs/development/python-modules/craft-application-1/default.nix
+++ b/pkgs/development/python-modules/craft-application-1/default.nix
@@ -6,7 +6,7 @@
   craft-cli,
   craft-parts,
   craft-providers,
-  pydantic-yaml-0,
+  pydantic-yaml,
   pyyaml,
   setuptools,
   setuptools-scm,
@@ -46,7 +46,7 @@ buildPythonPackage rec {
     craft-cli
     craft-parts
     craft-providers
-    pydantic-yaml-0
+    pydantic-yaml
     pyyaml
   ];
 
diff --git a/pkgs/development/python-modules/craft-application/default.nix b/pkgs/development/python-modules/craft-application/default.nix
index add5e543937f..0c1fcdeb1f30 100644
--- a/pkgs/development/python-modules/craft-application/default.nix
+++ b/pkgs/development/python-modules/craft-application/default.nix
@@ -11,7 +11,7 @@
   git,
   hypothesis,
   nix-update-script,
-  pydantic-yaml-0,
+  pydantic-yaml,
   pyfakefs,
   pygit2,
   pytest-check,
@@ -54,7 +54,7 @@ buildPythonPackage rec {
     craft-grammar
     craft-parts
     craft-providers
-    pydantic-yaml-0
+    pydantic-yaml
     pygit2
     pyyaml
     snap-helpers
diff --git a/pkgs/development/python-modules/craft-parts/default.nix b/pkgs/development/python-modules/craft-parts/default.nix
index 19cd678be4c6..6d30084497f4 100644
--- a/pkgs/development/python-modules/craft-parts/default.nix
+++ b/pkgs/development/python-modules/craft-parts/default.nix
@@ -5,7 +5,7 @@
   nix-update-script,
   overrides,
   pydantic_1,
-  pydantic-yaml-0,
+  pydantic-yaml,
   pyxdg,
   pyyaml,
   requests,
@@ -49,7 +49,7 @@ buildPythonPackage rec {
   dependencies = [
     overrides
     pydantic_1
-    pydantic-yaml-0
+    pydantic-yaml
     pyxdg
     pyyaml
     requests
diff --git a/pkgs/development/python-modules/pydantic-yaml-0/default.nix b/pkgs/development/python-modules/pydantic-yaml-0/default.nix
deleted file mode 100644
index d225d0e07150..000000000000
--- a/pkgs/development/python-modules/pydantic-yaml-0/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  deprecated,
-  importlib-metadata,
-  pydantic_1,
-  ruamel-yaml,
-  semver,
-  types-deprecated,
-  setuptools,
-  setuptools-scm,
-  pytest-mock,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "pydantic_yaml-0";
-  # nixpkgs-update: no auto update
-  version = "0.11.2";
-
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "NowanIlfideme";
-    repo = "pydantic-yaml";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-AeUyVav0/k4Fz69Qizn4hcJKoi/CDR9eUan/nJhWsDY=";
-  };
-
-  postPatch = ''
-    substituteInPlace src/pydantic_yaml/version.py \
-      --replace-fail "0.0.0" "${version}"
-  '';
-
-  nativeBuildInputs = [
-    setuptools
-    setuptools-scm
-  ];
-
-  propagatedBuildInputs = [
-    deprecated
-    importlib-metadata
-    pydantic_1
-    ruamel-yaml
-    semver
-    types-deprecated
-  ];
-
-  pythonImportsCheck = [ "pydantic_yaml" ];
-
-  nativeCheckInputs = [
-    pytest-mock
-    pytestCheckHook
-  ];
-
-  meta = {
-    description = "Small helper library that adds some YAML capabilities to pydantic";
-    homepage = "https://github.com/NowanIlfideme/pydantic-yaml";
-    changelog = "https://github.com/NowanIlfideme/pydantic-yaml/releases/tag/v${version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ jnsgruk ];
-  };
-}
diff --git a/pkgs/development/python-modules/pydantic-yaml/default.nix b/pkgs/development/python-modules/pydantic-yaml/default.nix
new file mode 100644
index 000000000000..737cbb683474
--- /dev/null
+++ b/pkgs/development/python-modules/pydantic-yaml/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  deprecated,
+  importlib-metadata,
+  pydantic_1,
+  ruamel-yaml,
+  semver,
+  types-deprecated,
+  setuptools,
+  setuptools-scm,
+  pytest-mock,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pydantic-yaml";
+  # nixpkgs-update: no auto update
+  version = "0.11.2";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "NowanIlfideme";
+    repo = "pydantic-yaml";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-AeUyVav0/k4Fz69Qizn4hcJKoi/CDR9eUan/nJhWsDY=";
+  };
+
+  postPatch = ''
+    substituteInPlace src/pydantic_yaml/version.py \
+      --replace-fail "0.0.0" "${version}"
+  '';
+
+  nativeBuildInputs = [
+    setuptools
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    deprecated
+    importlib-metadata
+    pydantic_1
+    ruamel-yaml
+    semver
+    types-deprecated
+  ];
+
+  pythonImportsCheck = [ "pydantic_yaml" ];
+
+  nativeCheckInputs = [
+    pytest-mock
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Small helper library that adds some YAML capabilities to pydantic";
+    homepage = "https://github.com/NowanIlfideme/pydantic-yaml";
+    changelog = "https://github.com/NowanIlfideme/pydantic-yaml/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jnsgruk ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 26082cf403c6..575e20694b36 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11112,7 +11112,7 @@ self: super: with self; {
 
   pydantic-settings = callPackage ../development/python-modules/pydantic-settings { };
 
-  pydantic-yaml-0 = callPackage ../development/python-modules/pydantic-yaml-0 { };
+  pydantic-yaml = callPackage ../development/python-modules/pydantic-yaml { };
 
   pydash = callPackage ../development/python-modules/pydash { };
 
