From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.mwxml: modernize
Date: Mon, 29 Jul 2024 07:19:32 +0000
Message-ID: <330805.patch.e766541c17b9@nixpkgs.nixlore.dev>
In-Reply-To: <330805@nixpkgs.nixlore.dev>
References: <330805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330805/commits/e766541c17b9879c4ec7925cc6874be3a8722254
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mwxml/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mwxml/default.nix b/pkgs/development/python-modules/mwxml/default.nix
index 8c912a4bc45d..7b24ef4c8bb4 100644
--- a/pkgs/development/python-modules/mwxml/default.nix
+++ b/pkgs/development/python-modules/mwxml/default.nix
@@ -12,8 +12,8 @@
 
 buildPythonPackage rec {
   pname = "mwxml";
-  format = "setuptools";
   version = "0.3.4";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
@@ -29,6 +29,8 @@ buildPythonPackage rec {
     })
   ];
 
+  build-system = [ setuptools ];
+
   dependencies = [
     jsonschema
     mwcli
@@ -39,11 +41,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "mwxml" ];
 
-  meta = with lib; {
+  meta = {
     description = "Set of utilities for processing MediaWiki XML dump data";
     mainProgram = "mwxml";
     homepage = "https://github.com/mediawiki-utilities/python-mwxml";
-    license = licenses.mit;
-    maintainers = with maintainers; [ GaetanLepage ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
   };
 }
