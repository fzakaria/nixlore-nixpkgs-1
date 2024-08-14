From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.types-lxml: 2024.02.09 -> 2024.08.07
Date: Wed, 14 Aug 2024 10:31:36 +0000
Message-ID: <334592.patch.0a5eedb187a4@nixpkgs.nixlore.dev>
In-Reply-To: <334592@nixpkgs.nixlore.dev>
References: <334592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334592/commits/0a5eedb187a4a058d032d2d84a61bc3466a96e90
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/abelcheung/types-lxml/releases/tag/2024.08.07
---
 .../python-modules/types-lxml/default.nix     | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/types-lxml/default.nix b/pkgs/development/python-modules/types-lxml/default.nix
index 03a90f292ee7..5f45fd8a4176 100644
--- a/pkgs/development/python-modules/types-lxml/default.nix
+++ b/pkgs/development/python-modules/types-lxml/default.nix
@@ -1,13 +1,15 @@
 {
   lib,
+  beautifulsoup4,
   buildPythonPackage,
+  cssselect,
   fetchFromGitHub,
+  html5lib,
   lxml,
+  pdm-backend,
   pyright,
   pytestCheckHook,
   pythonOlder,
-  setuptools,
-  setuptools-scm,
   typeguard,
   types-beautifulsoup4,
   typing-extensions,
@@ -15,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "types-lxml";
-  version = "2024.02.09";
+  version = "2024.08.07";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -24,20 +26,20 @@ buildPythonPackage rec {
     owner = "abelcheung";
     repo = "types-lxml";
     rev = "refs/tags/${version}";
-    hash = "sha256-vmRbzfwlGGxd64KX8j4B3O9c7kg7hXSsCEYq3WAFdmk=";
+    hash = "sha256-odllaOqqVGI/k84cro5YXkhDlUx+BRSe5WWwYWXhCY0=";
   };
 
-  nativeBuildInputs = [
-    setuptools
-    setuptools-scm
-  ];
+  build-system = [ pdm-backend ];
 
-  propagatedBuildInputs = [
+  dependencies = [
+    cssselect
     types-beautifulsoup4
     typing-extensions
   ];
 
   nativeCheckInputs = [
+    beautifulsoup4
+    html5lib
     lxml
     pyright
     pytestCheckHook
