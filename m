From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.paste: use `pyproject = true`
Date: Thu, 12 Sep 2024 19:25:12 +0000
Message-ID: <341434.patch.648e0938dd78@nixpkgs.nixlore.dev>
In-Reply-To: <341434@nixpkgs.nixlore.dev>
References: <341434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341434/commits/648e0938dd7835dceeb6dd7b068ed4c58340c125
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/paste/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/paste/default.nix b/pkgs/development/python-modules/paste/default.nix
index b7ac8fefb3a8..40a921726a67 100644
--- a/pkgs/development/python-modules/paste/default.nix
+++ b/pkgs/development/python-modules/paste/default.nix
@@ -11,12 +11,12 @@
 buildPythonPackage rec {
   pname = "paste";
   version = "3.10.1";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
-    owner = "cdent";
+    owner = "pasteorg";
     repo = "paste";
     rev = "refs/tags/${version}";
     hash = "sha256-NY/h6hbpluEu1XAv3o4mqoG+l0LXfM1dw7+G0Rm1E4o=";
@@ -26,7 +26,9 @@ buildPythonPackage rec {
     patchShebangs tests/cgiapp_data/
   '';
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     setuptools
     six
   ];
@@ -43,7 +45,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Tools for using a Web Server Gateway Interface stack";
     homepage = "https://pythonpaste.readthedocs.io/";
-    changelog = "https://github.com/cdent/paste/blob/${version}/docs/news.txt";
+    changelog = "https://github.com/pasteorg/paste/blob/${version}/docs/news.txt";
     license = licenses.mit;
     maintainers = [ ];
   };
