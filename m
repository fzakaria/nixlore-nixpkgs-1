From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.jupytext: 1.16.4 -> 1.16.6
Date: Sun, 22 Dec 2024 08:19:35 +0000
Message-ID: <367325.patch.ec64e921a338@nixpkgs.nixlore.dev>
In-Reply-To: <367325@nixpkgs.nixlore.dev>
References: <367325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367325/commits/ec64e921a33885ada694c2b22781b51e8e670b0c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jupytext/default.nix       | 46 ++++++++++++-------
 1 file changed, 29 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/jupytext/default.nix b/pkgs/development/python-modules/jupytext/default.nix
index df0fc676633f..1eb103445ff3 100644
--- a/pkgs/development/python-modules/jupytext/default.nix
+++ b/pkgs/development/python-modules/jupytext/default.nix
@@ -2,32 +2,39 @@
   lib,
   stdenv,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+
+  # build-system
   hatch-jupyter-builder,
   hatchling,
-  jupyter-client,
+
+  # dependencies
   markdown-it-py,
   mdit-py-plugins,
   nbformat,
-  notebook,
   packaging,
-  pytest-xdist,
-  pytestCheckHook,
-  pythonOlder,
   pyyaml,
+  pythonOlder,
   tomli,
+
+  # tests
+  jupyter-client,
+  notebook,
+  pytest-xdist,
+  pytestCheckHook,
+  versionCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "jupytext";
-  version = "1.16.4";
+  version = "1.16.6";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-KOM/RvLOekH7nWd6SiyVMnKFV5tkyhBEN8S56x5BdOk=";
+  src = fetchFromGitHub {
+    owner = "mwouts";
+    repo = "jupytext";
+    tag = "v${version}";
+    hash = "sha256-MkFTIHXpe0rYBJsaXwFqDEao+wSL2tG4JtPx1CjHGoY=";
   };
 
   build-system = [
@@ -48,7 +55,9 @@ buildPythonPackage rec {
     notebook
     pytest-xdist
     pytestCheckHook
+    versionCheckHook
   ];
+  versionCheckProgramArg = [ "--version" ];
 
   preCheck = ''
     # Tests that use a Jupyter notebook require $HOME to be writable
@@ -56,7 +65,10 @@ buildPythonPackage rec {
     export PATH=$out/bin:$PATH;
   '';
 
-  disabledTestPaths = [ "tests/external" ];
+  disabledTestPaths = [
+    # Requires the `git` python module
+    "tests/external"
+  ];
 
   disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
     # requires access to trash
@@ -68,12 +80,12 @@ buildPythonPackage rec {
     "jupytext.cli"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Jupyter notebooks as Markdown documents, Julia, Python or R scripts";
     homepage = "https://github.com/mwouts/jupytext";
-    changelog = "https://github.com/mwouts/jupytext/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = teams.jupyter.members;
+    changelog = "https://github.com/mwouts/jupytext/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = lib.teams.jupyter.members;
     mainProgram = "jupytext";
   };
 }
