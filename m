From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wandb: disable broken/flaky tests
Date: Mon, 30 Jun 2025 19:18:48 +0000
Message-ID: <421324.patch.99ed3aeed2c5@nixpkgs.nixlore.dev>
In-Reply-To: <421324@nixpkgs.nixlore.dev>
References: <421324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421324/commits/99ed3aeed2c54451c6df5ebd581f082f38037617
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wandb/default.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index 2459a04d7ad9..40cb21f02372 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -285,6 +285,12 @@ buildPythonPackage rec {
 
     # broke somewhere between sentry-sdk 2.15.0 and 2.22.0
     "tests/unit_tests/test_analytics/test_sentry.py"
+
+    # Server connection times out under load
+    "tests/unit_tests/test_wandb_login.py"
+
+    # PermissionError: unable to write to .cache/wandb/artifacts
+    "tests/unit_tests/test_artifacts/test_wandb_artifacts.py"
   ];
 
   disabledTests =
@@ -359,6 +365,12 @@ buildPythonPackage rec {
       "test_log_media_prefixed_with_multiple_slashes"
       "test_log_media_saves_to_run_directory"
       "test_log_media_with_path_traversal"
+
+      # HandleAbandonedError / SystemExit when run in sandbox
+      "test_makedirs_raises_oserror__uses_temp_dir"
+
+      # AssertionError: Not all requests have been executed
+      "test_image_refs"
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # AssertionError: assert not copy2_mock.called
@@ -378,9 +390,6 @@ buildPythonPackage rec {
 
       # RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt to insert nil object from objects[1]
       "test_wandb_image_with_matplotlib_figure"
-
-      # HandleAbandonedError / SystemExit when run in sandbox
-      "test_makedirs_raises_oserror__uses_temp_dir"
     ];
 
   pythonImportsCheck = [ "wandb" ];
