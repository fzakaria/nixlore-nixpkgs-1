From: "Arsenii Zorin" <me@wrb.bz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.lxml-html-clean: pin libxml2 to 2.13.8
Date: Wed, 25 Jun 2025 13:08:56 +0000
Message-ID: <419870.patch.b4cd3402666f@nixpkgs.nixlore.dev>
In-Reply-To: <419870@nixpkgs.nixlore.dev>
References: <419870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419870/commits/b4cd3402666fb5f8b54bc58731cef5e63f59c639
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lxml-html-clean/default.nix               | 29 ++++++++++++++++---
 1 file changed, 25 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/lxml-html-clean/default.nix b/pkgs/development/python-modules/lxml-html-clean/default.nix
index 36c2e7e478eb..2d12af84bb0f 100644
--- a/pkgs/development/python-modules/lxml-html-clean/default.nix
+++ b/pkgs/development/python-modules/lxml-html-clean/default.nix
@@ -1,14 +1,33 @@
 {
   lib,
-  buildPythonPackage,
   fetchFromGitHub,
-  lxml,
   unittestCheckHook,
   pythonOlder,
   setuptools,
 }:
 
-buildPythonPackage rec {
+let
+  overlays = [
+    (
+      self: super:
+      let
+        libxml2_13_8 = super.libxml2.overrideAttrs (oldAttrs: {
+          version = "2.13.8";
+          src = super.fetchurl {
+            url = "mirror://gnome/sources/libxml2/2.13/libxml2-2.13.8.tar.xz";
+            hash = "sha256-J3KUyzMRmrcbK8gfL0Rem8lDW4k60VuyzSsOhZoO6Eo=";
+          };
+        });
+      in
+      {
+        libxml2 = libxml2_13_8;
+      }
+    )
+  ];
+
+  pkgs = import <nixpkgs> { overlays = overlays; };
+in
+pkgs.python3Packages.buildPythonPackage rec {
   pname = "lxml-html-clean";
   version = "0.4.2";
   pyproject = true;
@@ -24,7 +43,9 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  dependencies = [ lxml ];
+  dependencies = [
+    (pkgs.python3Packages.lxml)
+  ];
 
   nativeCheckInputs = [ unittestCheckHook ];
 
