From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.xmltodict: 0.13.0 -> 0.14.2
Date: Thu, 17 Oct 2024 21:27:33 +0000
Message-ID: <349376.patch.3943054dc09f@nixpkgs.nixlore.dev>
In-Reply-To: <349376@nixpkgs.nixlore.dev>
References: <349376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349376/commits/3943054dc09f776682c1c43ba5827beaa640aa6b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/martinblech/xmltodict/blob/v0.14.2/CHANGELOG.md
---
 .../python-modules/xmltodict/default.nix            | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/xmltodict/default.nix b/pkgs/development/python-modules/xmltodict/default.nix
index 0000eea5f405..166f53fd3d1a 100644
--- a/pkgs/development/python-modules/xmltodict/default.nix
+++ b/pkgs/development/python-modules/xmltodict/default.nix
@@ -3,18 +3,24 @@
   buildPythonPackage,
   fetchPypi,
   pytestCheckHook,
+  pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "xmltodict";
-  version = "0.13.0";
-  format = "setuptools";
+  version = "0.14.2";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-NBWVpIjj4BqFqdiRHYkS/ZIu3l/sxNzkN+tLbI0DflY=";
+    hash = "sha256-IB58KLshDjdJmdHd5jgpI6sO0ail+u7OSKtSW3gQpVM=";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "xmltodict" ];
@@ -22,6 +28,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Makes working with XML feel like you are working with JSON";
     homepage = "https://github.com/martinblech/xmltodict";
+    changelog = "https://github.com/martinblech/xmltodict/blob/v${version}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = [ ];
   };
