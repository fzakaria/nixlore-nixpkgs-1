From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] python312Packages.manifestoo: refactor
Date: Sun, 14 Apr 2024 20:25:19 +0000
Message-ID: <304105.patch.80c133de66cd@nixpkgs.nixlore.dev>
In-Reply-To: <304105@nixpkgs.nixlore.dev>
References: <304105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304105/commits/80c133de66cd6ea21c913d1c357e1b76ead87855
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/manifestoo/default.nix     | 54 +++++++++----------
 1 file changed, 27 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/python-modules/manifestoo/default.nix b/pkgs/development/python-modules/manifestoo/default.nix
index f811824f1f19..832cc55ab6a0 100644
--- a/pkgs/development/python-modules/manifestoo/default.nix
+++ b/pkgs/development/python-modules/manifestoo/default.nix
@@ -1,48 +1,48 @@
-{ buildPythonPackage
-, fetchPypi
-, hatch-vcs
-, importlib-metadata
-, lib
-, manifestoo-core
-, nix-update-script
-, pytestCheckHook
-, pythonOlder
-, textual
-, typer
-, typing-extensions
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatch-vcs,
+  importlib-metadata,
+  manifestoo-core,
+  nix-update-script,
+  pytestCheckHook,
+  pythonOlder,
+  textual,
+  typer,
+  typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "manifestoo";
   version = "0.7";
-  format = "pyproject";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-gCGchc+fShBgt6fVJAx80+QnH+vxWo3jsIyePkFwhYE=";
   };
 
-  nativeBuildInputs = [
-    hatch-vcs
-  ];
+  build-system = [ hatch-vcs ];
 
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
+  propagatedBuildInputs =
+    [
+      manifestoo-core
+      textual
+      typer
+    ]
+    ++ typer.optional-dependencies.standard ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
 
-  propagatedBuildInputs = [
-    manifestoo-core
-    textual
-    typer
-  ]
-  ++ typer.passthru.optional-dependencies.standard
-  ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
-  passthru.updateScript = nix-update-script { };
+  pythonImportsCheck = [ "manifestoo" ];
 
   meta = with lib; {
     description = "A tool to reason about Odoo addons manifests";
     homepage = "https://github.com/acsone/manifestoo";
+    changelog = "https://github.com/acsone/manifestoo/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ yajo ];
   };
