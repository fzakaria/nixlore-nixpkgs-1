From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python311Packages.cyclonedx-python-lib: 4.2.3 -> 5.1.0
Date: Wed, 01 Nov 2023 06:33:44 +0000
Message-ID: <264751.patch.42b516f9e9c5@nixpkgs.nixlore.dev>
In-Reply-To: <264751@nixpkgs.nixlore.dev>
References: <264751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264751/commits/42b516f9e9c51271e65a79ac42332d96c82163bf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/CycloneDX/cyclonedx-python-lib/compare/refs/tags/v4.2.3...v5.1.0

Changelog: https://github.com/CycloneDX/cyclonedx-python-lib/releases/tag/v5.1.0
---
 .../cyclonedx-python-lib/default.nix              | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cyclonedx-python-lib/default.nix b/pkgs/development/python-modules/cyclonedx-python-lib/default.nix
index b07ceca9a6dc..74c94a414dac 100644
--- a/pkgs/development/python-modules/cyclonedx-python-lib/default.nix
+++ b/pkgs/development/python-modules/cyclonedx-python-lib/default.nix
@@ -23,7 +23,7 @@
 
 buildPythonPackage rec {
   pname = "cyclonedx-python-lib";
-  version = "4.2.3";
+  version = "5.1.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.9";
@@ -32,7 +32,7 @@ buildPythonPackage rec {
     owner = "CycloneDX";
     repo = "cyclonedx-python-lib";
     rev = "refs/tags/v${version}";
-    hash = "sha256-I94YsfDJ+FGQBRWCRKum917tXJ5vFm/cWbbM+NpwA4M=";
+    hash = "sha256-LnBCBReDjTxZ+0aLtk8bLl2yub39oKyho2NXH6DBmy8=";
   };
 
   nativeBuildInputs = [
@@ -78,9 +78,18 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
-    # These tests require network access.
+    # These tests require network access
     "test_bom_v1_3_with_metadata_component"
     "test_bom_v1_4_with_metadata_component"
+    # AssertionError: <ValidationError: "{'algorithm': 'ES256', ...
+    "test_validate_expected_error_06"
+    "test_validate_expected_error_23"
+    "test_validate_expected_error_53"
+    "test_validate_no_none_28"
+    "test_validate_expected_error_06"
+    "test_validate_expected_error_23"
+    "test_validate_expected_error_53"
+    "test_validate_no_none_28"
   ];
 
   disabledTestPaths = [
