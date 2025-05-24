From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python313Packages.beautifulsoup4: 4.12.3 -> 4.13.4
Date: Sat, 24 May 2025 01:39:56 +0000
Message-ID: <410371.patch.a375a2bf06e6@nixpkgs.nixlore.dev>
In-Reply-To: <410371@nixpkgs.nixlore.dev>
References: <410371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410371/commits/a375a2bf06e6f0554c8ef18f21e22e59e324f8c2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.launchpad.net/beautifulsoup/tree/CHANGELOG?h=4.13.4
---
 .../python-modules/beautifulsoup4/default.nix | 49 ++++++++++---------
 1 file changed, 26 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/beautifulsoup4/default.nix b/pkgs/development/python-modules/beautifulsoup4/default.nix
index a0fbb4ade834..9c6875178742 100644
--- a/pkgs/development/python-modules/beautifulsoup4/default.nix
+++ b/pkgs/development/python-modules/beautifulsoup4/default.nix
@@ -2,15 +2,26 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  fetchpatch,
-  chardet,
+
+  # build-system
   hatchling,
+
+  # docs
+  sphinxHook,
+
+  # dependencies
+  soupsieve,
+  typing-extensions,
+
+  # optional-dependencies
+  chardet,
+  charset-normalizer,
+  faust-cchardet,
   html5lib,
   lxml,
+
+  # tests
   pytestCheckHook,
-  pythonOlder,
-  soupsieve,
-  sphinxHook,
 
   # for passthru.tests
   html-sanitizer,
@@ -23,7 +34,7 @@
 
 buildPythonPackage rec {
   pname = "beautifulsoup4";
-  version = "4.12.3";
+  version = "4.13.4";
   pyproject = true;
 
   outputs = [
@@ -31,39 +42,31 @@ buildPythonPackage rec {
     "doc"
   ];
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-dOPRko7cBw0hdIGFxG4/szSQ8i9So63e6a7g9Pd4EFE=";
+    hash = "sha256-27PE4c6uau/r2vJCMkcmDNBiQwpBDjjGbyuqUKhDcZU=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "tests.patch";
-      url = "https://git.launchpad.net/beautifulsoup/patch/?id=9786a62726de5a8caba10021c4d4a58c8a3e9e3f";
-      hash = "sha256-FOMoJjT0RgqKjbTLN/qCuc0HjhKeenMcgwb9Fp8atAY=";
-    })
-  ];
+  build-system = [ hatchling ];
 
-  nativeBuildInputs = [
-    hatchling
-    sphinxHook
-  ];
+  nativeBuildInputs = [ sphinxHook ];
 
-  propagatedBuildInputs = [
-    chardet
+  dependencies = [
     soupsieve
+    typing-extensions
   ];
 
   optional-dependencies = {
+    chardet = [ chardet ];
+    cchardet = [ faust-cchardet ];
+    charset-normalizer = [ charset-normalizer ];
     html5lib = [ html5lib ];
     lxml = [ lxml ];
   };
 
   nativeCheckInputs = [
     pytestCheckHook
-  ] ++ lib.flatten (builtins.attrValues optional-dependencies);
+  ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
   pythonImportsCheck = [ "bs4" ];
 
