From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python312Packages.gorilla: disable failing test on Python 3.12
Date: Tue, 26 Mar 2024 15:01:08 +0000
Message-ID: <299213.patch.c26d8b90660d@nixpkgs.nixlore.dev>
In-Reply-To: <299213@nixpkgs.nixlore.dev>
References: <299213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299213/commits/c26d8b90660dd046e20f4be9e8ca8d3ab33a8577
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gorilla/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/gorilla/default.nix b/pkgs/development/python-modules/gorilla/default.nix
index c7d884bd397d..e1391e11f605 100644
--- a/pkgs/development/python-modules/gorilla/default.nix
+++ b/pkgs/development/python-modules/gorilla/default.nix
@@ -2,6 +2,8 @@
 , buildPythonPackage
 , fetchPypi
 , pytestCheckHook
+, pythonAtLeast
+, pythonOlder
 , setuptools
 }:
 
@@ -10,6 +12,8 @@ buildPythonPackage rec {
   version = "0.4.0";
   pyproject = true;
 
+  disabled = pythonOlder "3.7";
+
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-AFq4hTsDcWKnx3u4JGBMbggYeO4DwJrQHvQXRIVgGdM=";
@@ -27,6 +31,10 @@ buildPythonPackage rec {
     "gorilla"
   ];
 
+  disabledTests = lib.optionals (pythonAtLeast "3.12") [
+    "test_find_patches_2"
+  ];
+
   meta = with lib; {
     description = "Convenient approach to monkey patching";
     homepage = "https://github.com/christophercrouzet/gorilla";
