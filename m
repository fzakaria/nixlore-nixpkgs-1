From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.setuptoolsBuildHook: deprecate
Date: Sat, 10 May 2025 01:11:44 +0000
Message-ID: <405745.patch.37e34f052485@nixpkgs.nixlore.dev>
In-Reply-To: <405745@nixpkgs.nixlore.dev>
References: <405745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405745/commits/37e34f0524854720c169382e441aa1113a26e7f2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way this hook directly calls setup.py has been deprecated for years
now and we need to get off of it, before it eventually breaks.

All packages should migrate to `pyproject = true` and put the relevant
PEP517 builder (setuptools in this case) into `build-system`.

See https://blog.ganssle.io/articles/2021/10/setup-py-deprecated.html for details.
---
 doc/languages-frameworks/python.section.md                 | 2 +-
 .../interpreters/python/mk-python-derivation.nix           | 7 ++++---
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index c80cdc9ad148..ae8e01f84b3b 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -566,7 +566,7 @@ are used in [`buildPythonPackage`](#buildpythonpackage-function).
 - `pythonRelaxDepsHook` will relax Python dependencies restrictions for the package.
   See [example usage](#using-pythonrelaxdepshook).
 - `pythonRemoveBinBytecode` to remove bytecode from the `/bin` folder.
-- `setuptoolsBuildHook` to build a wheel using `setuptools`.
+- `setuptoolsBuildHook` executes`setup.py` directly, which is deprecated. Use the pypaBuildHook instead.
 - `sphinxHook` to build documentation and manpages using Sphinx.
 - `venvShellHook` to source a Python 3 `venv` at the `venvDir` location. A
   `venv` is created if it does not yet exist. `postVenvCreation` can be used to
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index b5aa006ba212..dce678a9a844 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -278,11 +278,12 @@ let
 
       isSetuptoolsDependency = isSetuptoolsDependency' (attrs.pname or null);
 
+      name = namePrefix + attrs.name or "${finalAttrs.pname}-${finalAttrs.version}";
+
     in
     (cleanAttrs attrs)
     // {
-
-      name = namePrefix + attrs.name or "${finalAttrs.pname}-${finalAttrs.version}";
+      inherit name;
 
       inherit catchConflicts;
 
@@ -314,7 +315,7 @@ let
           unzip
         ]
         ++ optionals (format' == "setuptools") [
-          setuptoolsBuildHook
+          (lib.warn "${name} uses the deprecated setuptools format. Remove `format` and configure `pyproject = true` and `build-system = [ setuptools ]` instead." setuptoolsBuildHook)
         ]
         ++ optionals (format' == "pyproject") [
           (
