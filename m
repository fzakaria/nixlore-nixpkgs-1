From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.willow: refactor
Date: Thu, 07 Dec 2023 07:00:52 +0000
Message-ID: <272615.patch.ce6fd1930385@nixpkgs.nixlore.dev>
In-Reply-To: <272615@nixpkgs.nixlore.dev>
References: <272615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272615/commits/ce6fd19303851353d4ae7cd0e3a3127a4fc54d61
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/willow/default.nix         | 35 ++++++++++---------
 1 file changed, 18 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/willow/default.nix b/pkgs/development/python-modules/willow/default.nix
index 7f5b06223ee6..2a6e479cfa1b 100644
--- a/pkgs/development/python-modules/willow/default.nix
+++ b/pkgs/development/python-modules/willow/default.nix
@@ -1,32 +1,24 @@
 { lib
 , buildPythonPackage
+, defusedxml
 , fetchFromGitHub
-, pythonOlder
-
-# build-system
-, flit-core
-
-# dependencies
 , filetype
-, defusedxml
-
-# optional-dependencies
-, pillow-heif
-
-# tests
+, flit-core
 , numpy
 , opencv4
 , pillow
+, pillow-heif
 , pytestCheckHook
+, pythonOlder
 , wand
 }:
 
 buildPythonPackage rec {
   pname = "willow";
   version = "1.7.0";
-  format = "pyproject";
+  pyproject = true;
 
-  disabled = pythonOlder "2.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "wagtail";
@@ -48,19 +40,28 @@ buildPythonPackage rec {
     heif = [
       pillow-heif
     ];
+    pillow = [
+      pillow
+    ];
+    wand = [
+      wand
+    ];
   };
 
   nativeCheckInputs = [
     numpy
     opencv4
     pytestCheckHook
-    pillow
-    wand
-  ] ++ passthru.optional-dependencies.heif;
+  ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
+
+  pythonImportsCheck = [
+    "willow"
+  ];
 
   meta = with lib; {
     description = "A Python image library that sits on top of Pillow, Wand and OpenCV";
     homepage = "https://github.com/torchbox/Willow/";
+    changelog = "https://github.com/wagtail/Willow/blob/v${version}/docs/changelog.rst";
     license = licenses.bsd2;
     maintainers = with maintainers; [ desiderius ];
   };
