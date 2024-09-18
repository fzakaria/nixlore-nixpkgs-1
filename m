From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.magicgui: 0.5.1 -> 0.9.1
Date: Wed, 18 Sep 2024 03:16:58 +0000
Message-ID: <342707.patch.80176cfbe29d@nixpkgs.nixlore.dev>
In-Reply-To: <342707@nixpkgs.nixlore.dev>
References: <342707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342707/commits/80176cfbe29d6bec1285ff8b93aa63cffe09b2e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyapp-kit/magicgui/compare/refs/tags/v0.5.1...v0.9.1

Changelog: https://github.com/pyapp-kit/magicgui/blob/v0.9.1/CHANGELOG.md
---
 .../python-modules/magicgui/default.nix       | 36 ++++++++++++-------
 1 file changed, 23 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/magicgui/default.nix b/pkgs/development/python-modules/magicgui/default.nix
index 06476b9d9243..a996573f3078 100644
--- a/pkgs/development/python-modules/magicgui/default.nix
+++ b/pkgs/development/python-modules/magicgui/default.nix
@@ -1,37 +1,46 @@
 {
   lib,
   buildPythonPackage,
+  docstring-parser,
   fetchFromGitHub,
-  setuptools-scm,
+  hatch-vcs,
+  hatchling,
+  napari, # a reverse-dependency, for tests
+  psygnal,
+  pyside2,
   pytestCheckHook,
+  pythonOlder,
+  superqt,
   typing-extensions,
-  qtpy,
-  pyside2,
-  psygnal,
-  docstring-parser,
-  napari, # a reverse-dependency, for tests
 }:
+
 buildPythonPackage rec {
   pname = "magicgui";
-  version = "0.5.1";
+  version = "0.9.1";
+  pyproject = true;
 
-  format = "pyproject";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
-    owner = "napari";
+    owner = "pyapp-kit";
     repo = "magicgui";
     rev = "refs/tags/v${version}";
-    hash = "sha256-fVfBQaaT8/lUGqZRXjOPgvkC01Izb8Sxqn7RCqnW9bo=";
+    hash = "sha256-6ye29HtGQ8iwYE2kQ1wWIBC+bzFsMZmJR4eTXWwu7+U=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
-  propagatedBuildInputs = [
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  dependencies = [
     typing-extensions
-    qtpy
+    superqt
     pyside2
     psygnal
     docstring-parser
   ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   doCheck = false; # Reports "Fatal Python error"
@@ -43,6 +52,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Build GUIs from python functions, using magic.  (napari/magicgui)";
     homepage = "https://github.com/napari/magicgui";
+    changelog = "https://github.com/pyapp-kit/magicgui/blob/v${version}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ SomeoneSerge ];
   };
