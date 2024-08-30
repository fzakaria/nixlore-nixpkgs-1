From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python312Packages.suds: 1.1.2 -> 1.2.0
Date: Fri, 30 Aug 2024 00:36:07 +0000
Message-ID: <338283.patch.8875d1f8e6e0@nixpkgs.nixlore.dev>
In-Reply-To: <338283@nixpkgs.nixlore.dev>
References: <338283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338283/commits/8875d1f8e6e0d14c7cb8b12420a68805d754fc3b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/suds-community/suds/compare/refs/tags/v1.1.2...v1.2.0

Changelog: https://github.com/suds-community/suds/blob/v1.2.0/CHANGELOG.md
---
 pkgs/development/python-modules/suds/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/suds/default.nix b/pkgs/development/python-modules/suds/default.nix
index 054f0b0cb434..35dc2eeaa5bc 100644
--- a/pkgs/development/python-modules/suds/default.nix
+++ b/pkgs/development/python-modules/suds/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   pytestCheckHook,
   setuptools,
   six,
@@ -9,16 +9,20 @@
 
 buildPythonPackage rec {
   pname = "suds";
-  version = "1.1.2";
+  version = "1.2.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-HVz6dBFxk7JEpCM/JGxIPZ9BGYtEjF8UqLrRHE9knys=";
+  src = fetchFromGitHub {
+    owner = "suds-community";
+    repo = "suds";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-YdL+zDelRspQ6VMqa45vK1DDS3HjFvKE1P02USVBrEo=";
   };
 
   build-system = [ setuptools ];
 
+  env.SUDS_PACKAGE = "suds";
+
   nativeCheckInputs = [
     pytestCheckHook
     six
