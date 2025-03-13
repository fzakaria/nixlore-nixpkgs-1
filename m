From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] Revert "python313Packages.beautifulsoup4: 4.12.3 -> 4.13.3"
Date: Thu, 13 Mar 2025 18:13:41 +0000
Message-ID: <389579.patch.a2797cf31193@nixpkgs.nixlore.dev>
In-Reply-To: <389579@nixpkgs.nixlore.dev>
References: <389579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389579/commits/a2797cf311935ff521e5661822a71f278abf19cb
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit c1075e3e4b8f332815873ebaadedc22664babd9d.

API breakage that is visible in django-compressor.
---
 .../python-modules/beautifulsoup4/default.nix | 24 ++++++++++++-------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/beautifulsoup4/default.nix b/pkgs/development/python-modules/beautifulsoup4/default.nix
index c04050c54d81..a0fbb4ade834 100644
--- a/pkgs/development/python-modules/beautifulsoup4/default.nix
+++ b/pkgs/development/python-modules/beautifulsoup4/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  fetchpatch,
   chardet,
   hatchling,
   html5lib,
@@ -10,7 +11,6 @@
   pythonOlder,
   soupsieve,
   sphinxHook,
-  typing-extensions,
 
   # for passthru.tests
   html-sanitizer,
@@ -23,7 +23,7 @@
 
 buildPythonPackage rec {
   pname = "beautifulsoup4";
-  version = "4.13.3";
+  version = "4.12.3";
   pyproject = true;
 
   outputs = [
@@ -35,17 +35,25 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-G9MkBdrMkgtCuDugFkR0ftd0VqZXYOKF+8R2M87dr4s=";
+    hash = "sha256-dOPRko7cBw0hdIGFxG4/szSQ8i9So63e6a7g9Pd4EFE=";
   };
 
-  build-system = [ hatchling ];
+  patches = [
+    (fetchpatch {
+      name = "tests.patch";
+      url = "https://git.launchpad.net/beautifulsoup/patch/?id=9786a62726de5a8caba10021c4d4a58c8a3e9e3f";
+      hash = "sha256-FOMoJjT0RgqKjbTLN/qCuc0HjhKeenMcgwb9Fp8atAY=";
+    })
+  ];
 
-  nativeBuildInputs = [ sphinxHook ];
+  nativeBuildInputs = [
+    hatchling
+    sphinxHook
+  ];
 
-  dependencies = [
+  propagatedBuildInputs = [
     chardet
     soupsieve
-    typing-extensions
   ];
 
   optional-dependencies = {
@@ -55,7 +63,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
-  ] ++ lib.flatten (lib.attrValues optional-dependencies);
+  ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   pythonImportsCheck = [ "bs4" ];
 
