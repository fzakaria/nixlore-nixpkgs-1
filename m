From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.sphinxcontrib-confluencebuilder: refactor
Date: Mon, 05 Aug 2024 20:38:38 +0000
Message-ID: <332562.patch.5826544e2a61@nixpkgs.nixlore.dev>
In-Reply-To: <332562@nixpkgs.nixlore.dev>
References: <332562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332562/commits/5826544e2a61574cd6649efed5c7b97fbc46006c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                                | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-confluencebuilder/default.nix b/pkgs/development/python-modules/sphinxcontrib-confluencebuilder/default.nix
index 745e858a55aa..1710b5212fd9 100644
--- a/pkgs/development/python-modules/sphinxcontrib-confluencebuilder/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-confluencebuilder/default.nix
@@ -1,18 +1,21 @@
 {
   lib,
   buildPythonPackage,
+  docutils,
   fetchPypi,
   flit-core,
-  docutils,
-  sphinx,
-  requests,
   jinja2,
+  pythonOlder,
+  requests,
+  sphinx,
 }:
 
 buildPythonPackage rec {
   pname = "sphinxcontrib-confluencebuilder";
   version = "2.6.1";
-  format = "pyproject";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     pname = "sphinxcontrib_confluencebuilder";
@@ -20,9 +23,9 @@ buildPythonPackage rec {
     hash = "sha256-9ymYfxL50ZDGlLzo2LXiBnuo2svWxnl37H/c6ENACjA=";
   };
 
-  nativeBuildInputs = [ flit-core ];
+  build-system = [ flit-core ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     docutils
     sphinx
     requests
@@ -38,9 +41,10 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Confluence builder for sphinx";
-    mainProgram = "sphinx-build-confluence";
     homepage = "https://github.com/sphinx-contrib/confluencebuilder";
+    changelog = "https://github.com/sphinx-contrib/confluencebuilder/blob/v${version}/CHANGES.rst";
     license = licenses.bsd1;
     maintainers = with maintainers; [ graysonhead ];
+    mainProgram = "sphinx-build-confluence";
   };
 }
