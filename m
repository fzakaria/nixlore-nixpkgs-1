From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.instructor: disable tests that depend on `imghdr` module
Date: Mon, 27 Jan 2025 22:01:41 +0000
Message-ID: <377417.patch.d6c83aa40948@nixpkgs.nixlore.dev>
In-Reply-To: <377417@nixpkgs.nixlore.dev>
References: <377417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377417/commits/d6c83aa40948094d3f6c7b5e276deb9b602388ef
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/instructor/default.nix     | 24 ++++++++++++-------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/instructor/default.nix b/pkgs/development/python-modules/instructor/default.nix
index e2427cec22a3..982d848bcddb 100644
--- a/pkgs/development/python-modules/instructor/default.nix
+++ b/pkgs/development/python-modules/instructor/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
 
   # build-system
   poetry-core,
@@ -74,15 +75,22 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "instructor" ];
 
-  disabledTests = [
-    # Tests require OpenAI API key
-    "successfully"
-    "test_mode_functions_deprecation_warning"
-    "test_partial"
+  disabledTests =
+    [
+      # Tests require OpenAI API key
+      "successfully"
+      "test_mode_functions_deprecation_warning"
+      "test_partial"
 
-    # Requires unpackaged `vertexai`
-    "test_json_preserves_description_of_non_english_characters_in_json_mode"
-  ];
+      # Requires unpackaged `vertexai`
+      "test_json_preserves_description_of_non_english_characters_in_json_mode"
+    ]
+    ++ lib.optionals (pythonAtLeast "3.13") [
+      # ModuleNotFoundError: No module named 'imghdr'
+      # Removed in Python 3.13: https://docs.python.org/3/library/imghdr.html
+      "test_raw_base64_autodetect_jpeg"
+      "test_raw_base64_autodetect_png"
+    ];
 
   disabledTestPaths = [
     # Tests require OpenAI API key
