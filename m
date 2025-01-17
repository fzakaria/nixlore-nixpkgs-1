From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.sphinx-codeautolink: refactor
Date: Fri, 17 Jan 2025 15:04:54 +0000
Message-ID: <374567.patch.5b043b36c7af@nixpkgs.nixlore.dev>
In-Reply-To: <374567@nixpkgs.nixlore.dev>
References: <374567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374567/commits/5b043b36c7af2a903e84a891b2f8d4a7b9be13f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinx-codeautolink/default.nix         | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-codeautolink/default.nix b/pkgs/development/python-modules/sphinx-codeautolink/default.nix
index 9c80e6caebef..d02867e3189a 100644
--- a/pkgs/development/python-modules/sphinx-codeautolink/default.nix
+++ b/pkgs/development/python-modules/sphinx-codeautolink/default.nix
@@ -18,7 +18,7 @@
 buildPythonPackage rec {
   pname = "sphinx-codeautolink";
   version = "0.16.2";
-  format = "pyproject";
+  pyproject = true;
 
   outputs = [
     "out"
@@ -32,8 +32,9 @@ buildPythonPackage rec {
     hash = "sha256-pHo7uA7TXmNdSU8CFRO0heI5rYBw+JeQ2NijmirhhHk=";
   };
 
+  build-system = [ setuptools ];
+
   nativeBuildInputs = [
-    setuptools
     sphinxHook
     sphinx-rtd-theme
     matplotlib
@@ -42,7 +43,7 @@ buildPythonPackage rec {
 
   sphinxRoot = "docs/src";
 
-  propagatedBuildInputs = [
+  dependencies = [
     sphinx
     beautifulsoup4
   ];
