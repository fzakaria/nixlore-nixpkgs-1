From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.moderngl-window: 3.0.2 -> 3.0.3
Date: Tue, 03 Dec 2024 11:38:51 +0000
Message-ID: <361427.patch.ae09090884b5@nixpkgs.nixlore.dev>
In-Reply-To: <361427@nixpkgs.nixlore.dev>
References: <361427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361427/commits/ae09090884b55e608816cbf9efebaf3183790f48
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/moderngl/moderngl_window/compare/refs/tags/3.0.2...3.0.3

Changelog: https://github.com/moderngl/moderngl-window/blob/3.0.3/CHANGELOG.md
---
 .../python-modules/moderngl-window/default.nix            | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/moderngl-window/default.nix b/pkgs/development/python-modules/moderngl-window/default.nix
index 0f24382261fe..e9eed7317097 100644
--- a/pkgs/development/python-modules/moderngl-window/default.nix
+++ b/pkgs/development/python-modules/moderngl-window/default.nix
@@ -22,20 +22,22 @@
   pysdl2,
   pyside2,
   pyqt5,
+  reportlab,
+  av,
 
   mesa,
 }:
 
 buildPythonPackage rec {
   pname = "moderngl-window";
-  version = "3.0.2";
+  version = "3.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "moderngl";
     repo = "moderngl_window";
     rev = "refs/tags/${version}";
-    hash = "sha256-J7vcEuJC0fVYyalSm9jDT44mLThoMw78Xmj5Ap3Q9ME=";
+    hash = "sha256-WXHQVJJCE+7FQJjRgjnmpoGGnF20OQ6/X6Fnrzsp2fA=";
   };
 
   pythonRelaxDeps = [ "pillow" ];
@@ -62,6 +64,8 @@ buildPythonPackage rec {
     PySDL2 = [ pysdl2 ];
     PySide2 = [ pyside2 ];
     pyqt5 = [ pyqt5 ];
+    pdf = [ reportlab ];
+    av = [ av ];
   };
 
   # Tests need a display to run.
