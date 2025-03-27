From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.swh-core: enable `systemd` tests
Date: Thu, 27 Mar 2025 16:25:16 +0000
Message-ID: <393769.patch.8ca292031374@nixpkgs.nixlore.dev>
In-Reply-To: <393769@nixpkgs.nixlore.dev>
References: <393769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393769/commits/8ca2920313747d797bd8f99638ec93ea04894f38
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/swh-core/default.nix       | 41 ++++++++-----------
 1 file changed, 17 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/swh-core/default.nix b/pkgs/development/python-modules/swh-core/default.nix
index b3ff2d4ac851..aa0ca05d0318 100644
--- a/pkgs/development/python-modules/swh-core/default.nix
+++ b/pkgs/development/python-modules/swh-core/default.nix
@@ -13,11 +13,14 @@
   tenacity,
   setuptools,
   setuptools-scm,
+  aiohttp-utils,
   flask,
   hypothesis,
   iso8601,
   lzip,
   msgpack,
+  postgresql,
+  postgresqlTestHook,
   psycopg,
   pylzma,
   pytestCheckHook,
@@ -26,6 +29,7 @@
   pytest-postgresql,
   pytz,
   requests-mock,
+  systemd,
   types-deprecated,
   types-psycopg2,
   types-pytz,
@@ -70,12 +74,15 @@ buildPythonPackage rec {
   __darwinAllowLocalNetworking = true;
 
   nativeCheckInputs = [
+    aiohttp-utils
     flask
     hypothesis
     iso8601
     lzip
     msgpack
-    psycopg
+    postgresql
+    postgresqlTestHook
+    psycopg.optional-dependencies.pool
     pylzma
     pytestCheckHook
     pytest-aiohttp
@@ -83,6 +90,7 @@ buildPythonPackage rec {
     pytest-postgresql
     pytz
     requests-mock
+    systemd
     types-deprecated
     types-psycopg2
     types-pytz
@@ -92,29 +100,14 @@ buildPythonPackage rec {
     pkgs.zstd
   ];
 
-  disabledTests =
-    [
-      # ValueError: Unable to configure handler 'systemd'
-      "test_logging_configure_from_yaml"
-    ]
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
-      # FileExistsError: [Errno 17] File exists:
-      "test_uncompress_upper_archive_extension"
-      # AssertionError: |500 - 632.1152460000121| not within 100
-      "test_timed_coroutine"
-      "test_timed_start_stop_calls"
-      "test_timed"
-      "test_timed_no_metric"
-    ];
-
-  disabledTestPaths = [
-    # ModuleNotFoundError: No module named 'aiohttp_utils'
-    "swh/core/api/tests/test_async.py"
-    "swh/core/api/tests/test_rpc_server_asynchronous.py"
-    # ModuleNotFoundError: No module named 'systemd'
-    "swh/core/tests/test_logger.py"
-    # ModuleNotFoundError: No module named 'psycopg_pool'
-    "swh/core/db/tests"
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # FileExistsError: [Errno 17] File exists:
+    "test_uncompress_upper_archive_extension"
+    # AssertionError: |500 - 632.1152460000121| not within 100
+    "test_timed_coroutine"
+    "test_timed_start_stop_calls"
+    "test_timed"
+    "test_timed_no_metric"
   ];
 
   meta = {
