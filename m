From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.scrapy-splash: 0.9.0 -> 0.11.1
Date: Sun, 23 Feb 2025 04:42:27 +0000
Message-ID: <384438.patch.a618a1231dcd@nixpkgs.nixlore.dev>
In-Reply-To: <384438@nixpkgs.nixlore.dev>
References: <384438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384438/commits/a618a1231dcd8a01c9af68a566496075b647f956
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scrapy-plugins/scrapy-splash/compare/refs/tags/0.9.0...0.11.1

Changelog: https://github.com/scrapy-plugins/scrapy-splash/blob/0.11.1/CHANGES.rst
---
 .../python-modules/scrapy-splash/default.nix  | 37 +++++++++++++------
 1 file changed, 25 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/scrapy-splash/default.nix b/pkgs/development/python-modules/scrapy-splash/default.nix
index f3de180ef948..a6491a8d3d17 100644
--- a/pkgs/development/python-modules/scrapy-splash/default.nix
+++ b/pkgs/development/python-modules/scrapy-splash/default.nix
@@ -1,34 +1,47 @@
 {
   lib,
-  fetchPypi,
   buildPythonPackage,
+  fetchFromGitHub,
+  hypothesis,
+  pytest-twisted,
+  pytestCheckHook,
   scrapy,
+  setuptools,
   six,
 }:
 
 buildPythonPackage rec {
   pname = "scrapy-splash";
-  version = "0.9.0";
-  format = "setuptools";
+  version = "0.11.1";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-7PEwJk3AjgxGHIYH7K13dGimStAd7bJinA+BvV/NcpU=";
+  src = fetchFromGitHub {
+    owner = "scrapy-plugins";
+    repo = "scrapy-splash";
+    tag = version;
+    hash = "sha256-eOWqSCuuZtUtaEuAew4g0P67N0zClaguHn2u4ZMT3FU=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     scrapy
     six
   ];
 
-  # no tests
-  doCheck = false;
   pythonImportsCheck = [ "scrapy_splash" ];
 
-  meta = with lib; {
+  nativeCheckInputs = [
+    hypothesis
+    pytest-twisted
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/scrapy-plugins/scrapy-splash/blob/${src.tag}/CHANGES.rst";
     description = "Scrapy+Splash for JavaScript integration";
     homepage = "https://github.com/scrapy-plugins/scrapy-splash";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ evanjs ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ evanjs ];
   };
 }
