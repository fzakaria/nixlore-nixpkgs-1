From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.great-tables: fix build
Date: Sun, 23 Feb 2025 04:28:29 +0000
Message-ID: <384436.patch.014021fd282a@nixpkgs.nixlore.dev>
In-Reply-To: <384436@nixpkgs.nixlore.dev>
References: <384436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384436/commits/014021fd282a73005f2352390d2eed5c2db0c758
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/great-tables/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/great-tables/default.nix b/pkgs/development/python-modules/great-tables/default.nix
index 8d3439970604..26b5b216e3c7 100644
--- a/pkgs/development/python-modules/great-tables/default.nix
+++ b/pkgs/development/python-modules/great-tables/default.nix
@@ -10,6 +10,8 @@
   # dependencies
   babel,
   commonmark,
+  css-inline,
+  faicons,
   htmltools,
   importlib-metadata,
   importlib-resources,
@@ -25,6 +27,7 @@
   pytestCheckHook,
   pytest-cov-stub,
   requests,
+  selenium,
   shiny,
   syrupy,
 }:
@@ -49,6 +52,8 @@ buildPythonPackage rec {
   dependencies = [
     babel
     commonmark
+    css-inline
+    faicons
     htmltools
     importlib-metadata
     importlib-resources
@@ -67,12 +72,14 @@ buildPythonPackage rec {
     pytestCheckHook
     pytest-cov-stub
     requests
+    selenium
     shiny
     syrupy
   ];
 
   disabledTests = [
     # require selenium with chrome driver:
+    "test_save_custom_webdriver"
     "test_save_image_file"
     "test_save_non_png"
   ];
