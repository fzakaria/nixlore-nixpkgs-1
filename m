From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pythonPackages.rope: fix 3.13 build
Date: Tue, 31 Dec 2024 13:43:00 +0000
Message-ID: <369668.patch.2b05b25c3d55@nixpkgs.nixlore.dev>
In-Reply-To: <369668@nixpkgs.nixlore.dev>
References: <369668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369668/commits/2b05b25c3d55e3b0352ae38f001f0993d595a228
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skip tests that are reported upstream as failing
---
 .../python-modules/rope/default.nix           | 20 +++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/rope/default.nix b/pkgs/development/python-modules/rope/default.nix
index d3a1408149f7..27ac5a2c32c2 100644
--- a/pkgs/development/python-modules/rope/default.nix
+++ b/pkgs/development/python-modules/rope/default.nix
@@ -5,6 +5,7 @@
   pytoolconfig,
   pytest-timeout,
   pytestCheckHook,
+  pythonAtLeast,
   pythonOlder,
   setuptools,
 }:
@@ -19,7 +20,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "python-rope";
     repo = "rope";
-    rev = "refs/tags/${version}";
+    tag = version;
     hash = "sha256-g/fta5gW/xPs3VaVuLtikfLhqCKyy1AKRnOcOXjQ8bA=";
   };
 
@@ -34,11 +35,18 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  disabledTests = [
-    "test_search_submodule"
-    "test_get_package_source_pytest"
-    "test_get_modname_folder"
-  ];
+  disabledTests =
+    [
+      "test_search_submodule"
+      "test_get_package_source_pytest"
+      "test_get_modname_folder"
+    ]
+    ++ lib.optionals (pythonAtLeast "3.13") [
+      # https://github.com/python-rope/rope/issues/801
+      "test_skipping_directories_not_accessible_because_of_permission_error"
+      "test_hint_parametrized_iterable"
+      "test_hint_parametrized_iterator"
+    ];
 
   meta = with lib; {
     description = "Python refactoring library";
