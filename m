From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wandb: Disable tests that fail in the Darwin sanbox
Date: Fri, 11 Jul 2025 22:18:01 +0000
Message-ID: <424446.patch.43d9376b752a@nixpkgs.nixlore.dev>
In-Reply-To: <424446@nixpkgs.nixlore.dev>
References: <424446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424446/commits/43d9376b752a3a386d6184c34d73a18e0ed71391
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wandb/default.nix          | 34 +++++++++++++------
 1 file changed, 24 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index fc044bacaccd..47544172f33a 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -279,19 +279,24 @@ buildPythonPackage rec {
     "--timeout=1024"
   ];
 
-  disabledTestPaths = [
-    # Require docker access
-    "tests/system_tests"
+  disabledTestPaths =
+    [
+      # Require docker access
+      "tests/system_tests"
 
-    # broke somewhere between sentry-sdk 2.15.0 and 2.22.0
-    "tests/unit_tests/test_analytics/test_sentry.py"
+      # broke somewhere between sentry-sdk 2.15.0 and 2.22.0
+      "tests/unit_tests/test_analytics/test_sentry.py"
 
-    # Server connection times out under load
-    "tests/unit_tests/test_wandb_login.py"
+      # Server connection times out under load
+      "tests/unit_tests/test_wandb_login.py"
 
-    # PermissionError: unable to write to .cache/wandb/artifacts
-    "tests/unit_tests/test_artifacts/test_wandb_artifacts.py"
-  ];
+      # PermissionError: unable to write to .cache/wandb/artifacts
+      "tests/unit_tests/test_artifacts/test_wandb_artifacts.py"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # Breaks in sandbox: "Timed out waiting for wandb service to start"
+      "tests/unit_tests/test_job_builder.py"
+    ];
 
   disabledTests =
     [
@@ -391,6 +396,15 @@ buildPythonPackage rec {
 
       # RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt to insert nil object from objects[1]
       "test_wandb_image_with_matplotlib_figure"
+
+      # AssertionError: assert 'did you mean https://api.wandb.ai' in '1'
+      "test_login_bad_host"
+
+      # Asserttion error: 1 != 0 (testing system exit code)
+      "test_login_host_trailing_slash_fix_invalid"
+
+      # Breaks in sandbox: "Timed out waiting for wandb service to start"
+      "test_setup_offline"
     ];
 
   pythonImportsCheck = [ "wandb" ];
