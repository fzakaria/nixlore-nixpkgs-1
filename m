From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] python311Packages.superqt: 0.3.8 -> 0.6.5
Date: Thu, 09 May 2024 15:57:07 +0000
Message-ID: <310365.patch.9a6840a19c7e@nixpkgs.nixlore.dev>
In-Reply-To: <310365@nixpkgs.nixlore.dev>
References: <310365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310365/commits/9a6840a19c7eb2fca7061c9c2d4f3d1c4df20663
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyapp-kit/superqt/compare/refs/tags/v0.3.8...v0.6.5

Changelog: https://github.com/pyapp-kit/superqt/releases/tag/v0.6.5
---
 .../python-modules/superqt/default.nix        | 22 +++++++++++++------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/superqt/default.nix b/pkgs/development/python-modules/superqt/default.nix
index a7a585d97c56..d6e814974e84 100644
--- a/pkgs/development/python-modules/superqt/default.nix
+++ b/pkgs/development/python-modules/superqt/default.nix
@@ -2,33 +2,40 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools-scm,
+  hatch-vcs,
+  hatchling,
   pyqt5,
   qtpy,
   typing-extensions,
   pytestCheckHook,
   pygments,
+  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "superqt";
   version = "0.6.5";
-  format = "pyproject";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
-    owner = "napari";
-    repo = pname;
+    owner = "pyapp-kit";
+    repo = "superqt";
     rev = "refs/tags/v${version}";
     hash = "sha256-zEMG2zscGDlRxtLn/lUTEjZBPabcwzMcj/kMcy3yOs8=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
 
-  propagatedBuildInputs = [
+  dependencies = [
+    pygments
     pyqt5
     qtpy
     typing-extensions
-    pygments
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
@@ -40,6 +47,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Missing widgets and components for Qt-python (napari/superqt)";
     homepage = "https://github.com/napari/superqt";
+    changelog = "https://github.com/pyapp-kit/superqt/releases/tag/v${version}";
     license = licenses.bsd3;
     maintainers = with maintainers; [ SomeoneSerge ];
   };
