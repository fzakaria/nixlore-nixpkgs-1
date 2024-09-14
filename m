From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.css-html-js-minify: refactor
Date: Sat, 14 Sep 2024 11:32:59 +0000
Message-ID: <341810.patch.302cf3818b7e@nixpkgs.nixlore.dev>
In-Reply-To: <341810@nixpkgs.nixlore.dev>
References: <341810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341810/commits/302cf3818b7e3ca3035434b78378ad3c5903862b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix build (https://hydra.nixos.org/build/271821834)
---
 .../css-html-js-minify/default.nix            | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/css-html-js-minify/default.nix b/pkgs/development/python-modules/css-html-js-minify/default.nix
index a1a26dd9eaa6..df6f74caa571 100644
--- a/pkgs/development/python-modules/css-html-js-minify/default.nix
+++ b/pkgs/development/python-modules/css-html-js-minify/default.nix
@@ -2,26 +2,36 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  distutils,
+  setuptools,
+  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "css-html-js-minify";
   version = "2.5.5";
-  format = "setuptools";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     inherit pname version;
     extension = "zip";
-    sha256 = "4a9f11f7e0496f5284d12111f3ba4ff5ff2023d12f15d195c9c48bd97013746c";
+    hash = "sha256-Sp8R9+BJb1KE0SER87pP9f8gI9EvFdGVycSL2XATdGw=";
   };
 
-  doCheck = false; # Tests are useless and broken
+  build-system = [
+    distutils
+    setuptools
+  ];
+
+  # Tests are useless and broken
+  doCheck = false;
 
   pythonImportsCheck = [ "css_html_js_minify" ];
 
   meta = with lib; {
     description = "StandAlone Async cross-platform Minifier for the Web";
-    mainProgram = "css-html-js-minify";
     homepage = "https://github.com/juancarlospaco/css-html-js-minify";
     license = with licenses; [
       gpl3Plus
@@ -29,5 +39,6 @@ buildPythonPackage rec {
       mit
     ];
     maintainers = with maintainers; [ FlorianFranzen ];
+    mainProgram = "css-html-js-minify";
   };
 }
