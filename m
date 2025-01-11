From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python312Packages.lazr-uri: 1.0.6 -> 1.0.7
Date: Sat, 11 Jan 2025 08:00:04 +0000
Message-ID: <372858.patch.34e6a88d27ce@nixpkgs.nixlore.dev>
In-Reply-To: <372858@nixpkgs.nixlore.dev>
References: <372858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372858/commits/34e6a88d27ceb6e0d81d5bd3b30063a4b3a4841c
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://git.launchpad.net/lazr.uri/tree/NEWS.rst
---
 .../python-modules/lazr-uri/default.nix       | 29 ++++++++++++-------
 1 file changed, 19 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/lazr-uri/default.nix b/pkgs/development/python-modules/lazr-uri/default.nix
index f714fa9ccd49..34f63c921fb0 100644
--- a/pkgs/development/python-modules/lazr-uri/default.nix
+++ b/pkgs/development/python-modules/lazr-uri/default.nix
@@ -1,28 +1,37 @@
 {
   lib,
   buildPythonPackage,
-  isPy27,
   fetchPypi,
   setuptools,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
-  pname = "lazr.uri";
-  version = "1.0.6";
-
-  disabled = isPy27; # namespace is broken for python2
+  pname = "lazr-uri";
+  version = "1.0.7";
+  pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "5026853fcbf6f91d5a6b11ea7860a641fe27b36d4172c731f4aa16b900cf8464";
+    pname = "lazr_uri";
+    inherit version;
+    hash = "sha256-7Qz28zPkUBFHUq+xzgwpnDasSxCQY+tQNUxPh/glo+4=";
   };
 
-  propagatedBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
+
+  dependencies = [ setuptools ];
+
+  pythonImportsCheck = [ "lazr.uri" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonNamespaces = [ "lazr" ];
 
-  meta = with lib; {
+  meta = {
     description = "Self-contained, easily reusable library for parsing, manipulating";
     homepage = "https://launchpad.net/lazr.uri";
-    license = licenses.lgpl3;
+    changelog = "https://git.launchpad.net/lazr.uri/tree/NEWS.rst?h=${version}";
+    license = lib.licenses.lgpl3Only;
     maintainers = [ ];
   };
 }
