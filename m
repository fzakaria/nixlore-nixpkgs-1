From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/4]_python3.pkgs.dataclass-wizard:_0.22.2_=E2=86=92_0.3?= =?utf-8?q?5.0?=
Date: Sat, 25 Jan 2025 19:30:08 +0000
Message-ID: <376785.patch.53a697e7aac0@nixpkgs.nixlore.dev>
In-Reply-To: <376785@nixpkgs.nixlore.dev>
References: <376785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376785/commits/53a697e7aac0e00ff14edc079630479955833995
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dataclass-wizard/default.nix              | 27 +++++++++----------
 1 file changed, 13 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/dataclass-wizard/default.nix b/pkgs/development/python-modules/dataclass-wizard/default.nix
index 620291f0e53d..fcd098912e46 100644
--- a/pkgs/development/python-modules/dataclass-wizard/default.nix
+++ b/pkgs/development/python-modules/dataclass-wizard/default.nix
@@ -5,9 +5,12 @@
   buildPythonPackage,
   pythonOlder,
   pythonAtLeast,
+  python-dotenv,
   pytimeparse,
   pyyaml,
   setuptools,
+  tomli,
+  tomli-w,
   typing-extensions,
   pytestCheckHook,
   pytest-mock,
@@ -15,21 +18,23 @@
 
 buildPythonPackage rec {
   pname = "dataclass-wizard";
-  version = "0.22.2";
+  version = "0.35.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rnag";
     repo = "dataclass-wizard";
     rev = "v${version}";
-    hash = "sha256-Ufi4lZc+UkM6NZr4bS2OibpOmMjyiBEoVKxmrqauW50=";
+    hash = "sha256-Ed9/y2blOGYfNcmCCAe4TPWssKWUS0gxvRXKMf+cJh0=";
   };
 
   build-system = [ setuptools ];
-  dependencies = lib.optional (pythonOlder "3.9") typing-extensions;
+  dependencies = lib.optional (pythonOlder "3.13") typing-extensions;
 
   optional-dependencies = {
+    dotenv = [ python-dotenv ];
     timedelta = [ pytimeparse ];
+    toml = [ tomli tomli-w ];
     yaml = [ pyyaml ];
   };
 
@@ -38,17 +43,11 @@ buildPythonPackage rec {
     pytest-mock
   ] ++ lib.concatLists (lib.attrValues optional-dependencies);
 
-  disabledTests =
-    [ ]
-    ++ lib.optionals (pythonAtLeast "3.11") [
-      # Any/None internal changes, tests need adjusting upstream
-      "without_type_hinting"
-      "default_dict"
-      "test_frozenset"
-      "test_set"
-      "date_times_with_custom_pattern"
-      "from_dict_handles_identical_cased_json_keys"
-    ];
+  disabledTests = [
+    # TypeError: dumps() got an unexpected keyword argument 'indent'
+    "test_catch_all"  # overly broad, but we're limited by pytest's selector syntax
+    "test_toml_wizard_methods"
+  ];
 
   pythonImportsCheck = [ "dataclass_wizard" ];
 
