From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maigret: format with nixfmt
Date: Wed, 22 May 2024 10:44:21 +0000
Message-ID: <313642.patch.28e3aa0f0a7a@nixpkgs.nixlore.dev>
In-Reply-To: <313642@nixpkgs.nixlore.dev>
References: <313642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313642/commits/28e3aa0f0a7a05be11a5ed5537dfeb7ea13e89f7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/maigret/default.nix | 51 ++++++++++++-------------
 1 file changed, 24 insertions(+), 27 deletions(-)

diff --git a/pkgs/tools/security/maigret/default.nix b/pkgs/tools/security/maigret/default.nix
index 4ed5a11eb8bc..a5d6e0c9a455 100644
--- a/pkgs/tools/security/maigret/default.nix
+++ b/pkgs/tools/security/maigret/default.nix
@@ -1,8 +1,9 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, fetchpatch
-, python3
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  python3,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -26,9 +27,7 @@ python3.pkgs.buildPythonApplication rec {
     })
   ];
 
-  build-system = with python3.pkgs; [
-    setuptools
-  ];
+  build-system = with python3.pkgs; [ setuptools ];
 
   dependencies = with python3.pkgs; [
     aiodns
@@ -81,32 +80,30 @@ python3.pkgs.buildPythonApplication rec {
 
   pythonRelaxDeps = true;
 
-  pythonRemoveDeps = [
-    "future-annotations"
-  ];
+  pythonRemoveDeps = [ "future-annotations" ];
 
   pytestFlagsArray = [
     # DeprecationWarning: There is no current event loop
     "-W ignore::DeprecationWarning"
   ];
 
-  disabledTests = [
-    # Tests require network access
-    "test_extract_ids_from_page"
-    "test_import_aiohttp_cookies"
-    "test_maigret_results"
-    "test_pdf_report"
-    "test_self_check_db_negative_enabled"
-    "test_self_check_db_positive_enable"
-  ] ++ lib.optionals stdenv.isDarwin [
-    # AsyncioProgressbarExecutor is slower on darwin than it should be,
-    # Upstream issue: https://github.com/soxoj/maigret/issues/679
-    "test_asyncio_progressbar_executor"
-  ];
+  disabledTests =
+    [
+      # Tests require network access
+      "test_extract_ids_from_page"
+      "test_import_aiohttp_cookies"
+      "test_maigret_results"
+      "test_pdf_report"
+      "test_self_check_db_negative_enabled"
+      "test_self_check_db_positive_enable"
+    ]
+    ++ lib.optionals stdenv.isDarwin [
+      # AsyncioProgressbarExecutor is slower on darwin than it should be,
+      # Upstream issue: https://github.com/soxoj/maigret/issues/679
+      "test_asyncio_progressbar_executor"
+    ];
 
-  pythonImportsCheck = [
-    "maigret"
-  ];
+  pythonImportsCheck = [ "maigret" ];
 
   meta = with lib; {
     description = "Tool to collect details about an username";
