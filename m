From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.sphinx-material: refactor
Date: Sat, 14 Sep 2024 11:33:00 +0000
Message-ID: <341810.patch.36e343e8a113@nixpkgs.nixlore.dev>
In-Reply-To: <341810@nixpkgs.nixlore.dev>
References: <341810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341810/commits/36e343e8a113a454bf0d7e57216b77b072f065fe
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sphinx-material/default.nix               | 20 ++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-material/default.nix b/pkgs/development/python-modules/sphinx-material/default.nix
index c7faabcd5d8d..752c15928d40 100644
--- a/pkgs/development/python-modules/sphinx-material/default.nix
+++ b/pkgs/development/python-modules/sphinx-material/default.nix
@@ -7,14 +7,16 @@
   lxml,
   python-slugify,
   pythonOlder,
+  setuptools,
   sphinx,
   unidecode,
+  versioneer,
 }:
 
 buildPythonPackage rec {
   pname = "sphinx-material";
   version = "0.0.36";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -24,7 +26,17 @@ buildPythonPackage rec {
     hash = "sha256-7v9ffT3AFq8yuv33DGbmcdFch1Tb4GE9+9Yp++2RKGk=";
   };
 
-  propagatedBuildInputs = [
+  postPatch = ''
+    # Remove vendorized versioneer.py
+    rm versioneer.py
+  '';
+
+  build-system = [
+    setuptools
+    versioneer
+  ];
+
+  dependencies = [
     sphinx
     beautifulsoup4
     python-slugify
@@ -33,13 +45,15 @@ buildPythonPackage rec {
     lxml
   ];
 
-  doCheck = false; # no tests
+  # Module has no tests
+  doCheck = false;
 
   pythonImportsCheck = [ "sphinx_material" ];
 
   meta = with lib; {
     description = "Material-based, responsive theme inspired by mkdocs-material";
     homepage = "https://bashtage.github.io/sphinx-material";
+    changelog = "https://github.com/bashtage/sphinx-material/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ FlorianFranzen ];
   };
