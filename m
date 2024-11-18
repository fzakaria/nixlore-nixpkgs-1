From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] harlequin: enable tests
Date: Mon, 18 Nov 2024 15:37:00 +0000
Message-ID: <356997.patch.f673b7793387@nixpkgs.nixlore.dev>
In-Reply-To: <356997@nixpkgs.nixlore.dev>
References: <356997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356997/commits/f673b779338786f6553c7118ed1703fa6072260e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harlequin/package.nix | 57 ++++++++++++++++++---------
 1 file changed, 38 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
index 6451391a4d83..4f9afa90bd28 100644
--- a/pkgs/by-name/ha/harlequin/package.nix
+++ b/pkgs/by-name/ha/harlequin/package.nix
@@ -6,6 +6,7 @@
   testers,
   nix-update-script,
   versionCheckHook,
+  glibcLocales,
   withPostgresAdapter ? true,
   withBigQueryAdapter ? true,
 }:
@@ -21,34 +22,32 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-ov9pMvFzJAMfOM7JeSgnp6dZ424GiRaH7W5OCKin9Jk=";
   };
 
-  build-system = with python3Packages; [
-    poetry-core
-  ];
+  pythonRelaxDeps = [ "textual" ];
+
+  build-system = with python3Packages; [ poetry-core ];
+
+  nativeBuildInputs = [ glibcLocales ];
 
   dependencies =
     with python3Packages;
     [
-      textual
-      textual-fastdatatable
-      textual-textarea
       click
-      rich-click
       duckdb
-      sqlfmt
-      platformdirs
       importlib-metadata
-      tomlkit
-      questionary
       numpy
       packaging
+      platformdirs
+      questionary
+      rich-click
+      sqlfmt
+      textual
+      textual-fastdatatable
+      textual-textarea
+      tomlkit
     ]
     ++ lib.optionals withPostgresAdapter [ harlequin-postgres ]
     ++ lib.optionals withBigQueryAdapter [ harlequin-bigquery ];
 
-  pythonRelaxDeps = [
-    "textual"
-  ];
-
   pythonImportsCheck = [
     "harlequin"
     "harlequin_duckdb"
@@ -60,17 +59,37 @@ python3Packages.buildPythonApplication rec {
     updateScript = nix-update-script { };
   };
 
-  nativeCheckInputs = [
-    versionCheckHook
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  nativeCheckInputs =
+    [
+      versionCheckHook
+    ]
+    ++ (with python3Packages; [
+      pytest-asyncio
+      pytestCheckHook
+    ]);
+
+  disabledTests = [
+    # Tests require network access
+    "test_connect_extensions"
+    "test_connect_prql"
+  ];
+
+  disabledTestPaths = [
+    # Tests requires more setup
+    "tests/functional_tests/"
   ];
 
   meta = {
     description = "The SQL IDE for Your Terminal";
     homepage = "https://harlequin.sh";
-    mainProgram = "harlequin";
+    changelog = "https://github.com/tconbeer/harlequin/releases/tag/v${version}";
     license = lib.licenses.mit;
+    mainProgram = "harlequin";
     maintainers = with lib.maintainers; [ pcboy ];
     platforms = lib.platforms.unix;
-    changelog = "https://github.com/tconbeer/harlequin/releases/tag/v${version}";
   };
 }
