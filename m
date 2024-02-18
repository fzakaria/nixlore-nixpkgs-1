From: "ocfox" <i@ocfox.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.superqt: 0.3.8 -> 0.6.1
Date: Sun, 18 Feb 2024 11:26:32 +0000
Message-ID: <289733.patch.50f78df6941d@nixpkgs.nixlore.dev>
In-Reply-To: <289733@nixpkgs.nixlore.dev>
References: <289733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289733/commits/50f78df6941d543a0180aa42c376952a03d5a818
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyapp-kit/superqt/compare/v0.3.8...v0.6.1

Changelog: https://github.com/pyapp-kit/superqt/blob/v0.6.1/CHANGELOG.md
---
 .../python-modules/superqt/default.nix        | 36 ++++++++++---------
 1 file changed, 19 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/superqt/default.nix b/pkgs/development/python-modules/superqt/default.nix
index e7c3aaa04589..d8c44c918dc9 100644
--- a/pkgs/development/python-modules/superqt/default.nix
+++ b/pkgs/development/python-modules/superqt/default.nix
@@ -1,44 +1,46 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, setuptools-scm
+, hatch-vcs
+, hatchling
+, packaging
+, pygments
 , pyqt5
 , qtpy
 , typing-extensions
-, pytestCheckHook
-, pygments
 }:
 
 buildPythonPackage rec {
   pname = "superqt";
-  version = "0.3.8";
-  format = "pyproject";
+  version = "0.6.1";
+  pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "napari";
-    repo = pname;
-    rev = "refs/tags/v${version}";
-    hash = "sha256-zEMG2zscGDlRxtLn/lUTEjZBPabcwzMcj/kMcy3yOs8=";
+    owner = "pyapp-kit";
+    repo = "superqt";
+    rev = "v${version}";
+    hash = "sha256-kSu3QAr9GHmTkH9fyOuuI9UGSUgsYDUROOeQppXFQZg=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  nativeBuildInputs = [
+    hatch-vcs
+    hatchling
+  ];
 
   propagatedBuildInputs = [
     pyqt5
+    packaging
+    pygments
     qtpy
     typing-extensions
-    pygments
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  doCheck = false; # Segfaults...
-
   pythonImportsCheck = [ "superqt" ];
 
   meta = with lib; {
-    description = "Missing widgets and components for Qt-python (napari/superqt)";
-    homepage = "https://github.com/napari/superqt";
+    description = "Missing widgets and components for Qt-python";
+    homepage = "https://github.com/pyapp-kit/superqt";
+    changelog = "https://github.com/pyapp-kit/superqt/blob/${src.rev}/CHANGELOG.md";
     license = licenses.bsd3;
     maintainers = with maintainers; [ SomeoneSerge ];
   };
