From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.jupytext: 1.16.6 -> 1.17.1
Date: Mon, 28 Apr 2025 01:48:15 +0000
Message-ID: <402412.patch.b29f354db106@nixpkgs.nixlore.dev>
In-Reply-To: <402412@nixpkgs.nixlore.dev>
References: <402412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402412/commits/b29f354db10618031282241204efcb4978feadb3
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mwouts/jupytext/blob/v1.17.1/CHANGELOG.md
---
 pkgs/development/python-modules/jupytext/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jupytext/default.nix b/pkgs/development/python-modules/jupytext/default.nix
index 67a6b7cff3af..690ccb79cbcf 100644
--- a/pkgs/development/python-modules/jupytext/default.nix
+++ b/pkgs/development/python-modules/jupytext/default.nix
@@ -20,6 +20,7 @@
   # tests
   jupyter-client,
   notebook,
+  pytest-asyncio,
   pytest-xdist,
   pytestCheckHook,
   versionCheckHook,
@@ -27,14 +28,14 @@
 
 buildPythonPackage rec {
   pname = "jupytext";
-  version = "1.16.6";
+  version = "1.17.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mwouts";
     repo = "jupytext";
     tag = "v${version}";
-    hash = "sha256-MkFTIHXpe0rYBJsaXwFqDEao+wSL2tG4JtPx1CjHGoY=";
+    hash = "sha256-Rkz2rite0hKcts4+3SmFsDF6tH2kQa4d2DtyZsAx3rA=";
   };
 
   build-system = [
@@ -53,6 +54,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     jupyter-client
     notebook
+    pytest-asyncio
     pytest-xdist
     pytestCheckHook
     versionCheckHook
@@ -63,6 +65,10 @@ buildPythonPackage rec {
     # Tests that use a Jupyter notebook require $HOME to be writable
     export HOME=$(mktemp -d);
     export PATH=$out/bin:$PATH;
+
+    substituteInPlace tests/functional/contents_manager/test_async_and_sync_contents_manager_are_in_sync.py \
+      --replace-fail "from black import FileMode, format_str" "" \
+      --replace-fail "format_str(sync_code, mode=FileMode())" "sync_code"
   '';
 
   disabledTestPaths = [
