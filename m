From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] copier: convert to python package instead of application
Date: Tue, 12 Mar 2024 07:53:46 +0000
Message-ID: <295245.patch.d85f21672d87@nixpkgs.nixlore.dev>
In-Reply-To: <295245@nixpkgs.nixlore.dev>
References: <295245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295245/commits/d85f21672d87dc5a323d88475c59a567a92cf081
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/copier/package.nix            | 62 +-------------
 .../python-modules/copier/default.nix         | 82 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 86 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/development/python-modules/copier/default.nix

diff --git a/pkgs/by-name/co/copier/package.nix b/pkgs/by-name/co/copier/package.nix
index 80e24c2f99b1..2c63d67dcb76 100644
--- a/pkgs/by-name/co/copier/package.nix
+++ b/pkgs/by-name/co/copier/package.nix
@@ -1,62 +1,4 @@
 {
-  lib,
-  git,
-  python3,
-  fetchFromGitHub,
+  python3Packages,
 }:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "copier";
-  version = "9.6.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "copier-org";
-    repo = "copier";
-    tag = "v${version}";
-    # Conflict on APFS on darwin
-    postFetch = ''
-      rm $out/tests/demo/doc/ma*ana.txt
-    '';
-    hash = "sha256-mezmXrOvfqbZGZadNZklQZt/OEKqRYnwugNkZc88t6o=";
-  };
-
-  POETRY_DYNAMIC_VERSIONING_BYPASS = version;
-
-  build-system = with python3.pkgs; [
-    poetry-core
-    poetry-dynamic-versioning
-  ];
-
-  dependencies = with python3.pkgs; [
-    colorama
-    decorator
-    dunamai
-    funcy
-    iteration-utilities
-    jinja2
-    jinja2-ansible-filters
-    mkdocs-material
-    mkdocs-mermaid2-plugin
-    mkdocstrings
-    packaging
-    pathspec
-    plumbum
-    pydantic
-    pygments
-    pyyaml
-    pyyaml-include
-    questionary
-  ];
-
-  makeWrapperArgs = [ "--suffix PATH : ${lib.makeBinPath [ git ]}" ];
-
-  meta = {
-    description = "Library and command-line utility for rendering projects templates";
-    homepage = "https://copier.readthedocs.io";
-    changelog = "https://github.com/copier-org/copier/blob/v${version}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ greg ];
-    mainProgram = "copier";
-  };
-}
+python3Packages.toPythonApplication python3Packages.copier
diff --git a/pkgs/development/python-modules/copier/default.nix b/pkgs/development/python-modules/copier/default.nix
new file mode 100644
index 000000000000..5a6bc6244477
--- /dev/null
+++ b/pkgs/development/python-modules/copier/default.nix
@@ -0,0 +1,82 @@
+{
+  buildPythonPackage,
+  colorama,
+  decorator,
+  dunamai,
+  fetchFromGitHub,
+  funcy,
+  git,
+  iteration-utilities,
+  jinja2,
+  jinja2-ansible-filters,
+  lib,
+  mkdocs-material,
+  mkdocs-mermaid2-plugin,
+  mkdocstrings,
+  packaging,
+  pathspec,
+  plumbum,
+  poetry-core,
+  poetry-dynamic-versioning,
+  pydantic,
+  pygments,
+  pyyaml,
+  pyyaml-include,
+  questionary,
+}:
+
+buildPythonPackage rec {
+  pname = "copier";
+  version = "9.6.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "copier-org";
+    repo = "copier";
+    tag = "v${version}";
+    # Conflict on APFS on darwin
+    postFetch = ''
+      rm $out/tests/demo/doc/ma*ana.txt
+    '';
+    hash = "sha256-mezmXrOvfqbZGZadNZklQZt/OEKqRYnwugNkZc88t6o=";
+  };
+
+  POETRY_DYNAMIC_VERSIONING_BYPASS = version;
+
+  build-system = [
+    poetry-core
+    poetry-dynamic-versioning
+  ];
+
+  dependencies = [
+    colorama
+    decorator
+    dunamai
+    funcy
+    iteration-utilities
+    jinja2
+    jinja2-ansible-filters
+    mkdocs-material
+    mkdocs-mermaid2-plugin
+    mkdocstrings
+    packaging
+    pathspec
+    plumbum
+    pydantic
+    pygments
+    pyyaml
+    pyyaml-include
+    questionary
+  ];
+
+  makeWrapperArgs = [ "--suffix PATH : ${lib.makeBinPath [ git ]}" ];
+
+  meta = {
+    description = "Library and command-line utility for rendering projects templates";
+    homepage = "https://copier.readthedocs.io";
+    changelog = "https://github.com/copier-org/copier/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ greg ];
+    mainProgram = "copier";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4e9257619529..7ed4467014cb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2871,6 +2871,8 @@ self: super: with self; {
 
   coordinates = callPackage ../development/python-modules/coordinates { };
 
+  copier = callPackage ../development/python-modules/copier { };
+
   copykitten = callPackage ../development/python-modules/copykitten { };
 
   coqpit = callPackage ../development/python-modules/coqpit { };
