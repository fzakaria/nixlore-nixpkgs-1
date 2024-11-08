From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] python313Packages.pytest-benchmark: disable failing test
Date: Fri, 08 Nov 2024 22:49:22 +0000
Message-ID: <354627.patch.bdfcd349ba70@nixpkgs.nixlore.dev>
In-Reply-To: <354627@nixpkgs.nixlore.dev>
References: <354627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354627/commits/bdfcd349ba70632b2949e424c1c0563920aae408
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytest-benchmark/default.nix              | 22 ++++++++++++-------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-benchmark/default.nix b/pkgs/development/python-modules/pytest-benchmark/default.nix
index cd50288d3d22..28b427f208f1 100644
--- a/pkgs/development/python-modules/pytest-benchmark/default.nix
+++ b/pkgs/development/python-modules/pytest-benchmark/default.nix
@@ -14,6 +14,7 @@
   pytest,
   pytestCheckHook,
   pytest-xdist,
+  pythonAtLeast,
   pythonOlder,
   setuptools,
 }:
@@ -62,14 +63,19 @@ buildPythonPackage rec {
     export HOME=$(mktemp -d)
   '';
 
-  disabledTests = lib.optionals (pythonOlder "3.12") [
-    # AttributeError: 'PluginImportFixer' object has no attribute 'find_spec'
-    "test_compare_1"
-    "test_compare_2"
-    "test_regression_checks"
-    "test_regression_checks_inf"
-    "test_rendering"
-  ];
+  disabledTests =
+    lib.optionals (pythonOlder "3.12") [
+      # AttributeError: 'PluginImportFixer' object has no attribute 'find_spec'
+      "test_compare_1"
+      "test_compare_2"
+      "test_regression_checks"
+      "test_regression_checks_inf"
+      "test_rendering"
+    ]
+    ++ lib.optionals (pythonAtLeast "3.13") [
+      # argparse usage changes mismatches test artifact
+      "test_help"
+    ];
 
   meta = with lib; {
     changelog = "https://github.com/ionelmc/pytest-benchmark/blob/${src.rev}/CHANGELOG.rst";
