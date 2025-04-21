From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python312Packages.google-cloud-bigquery: skip failing tests
Date: Mon, 21 Apr 2025 13:11:23 +0000
Message-ID: <400528.patch.81ad0ff8866e@nixpkgs.nixlore.dev>
In-Reply-To: <400528@nixpkgs.nixlore.dev>
References: <400528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400528/commits/81ad0ff8866e5b47fcd5aefe055b7930bf8ed5b8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-bigquery/default.nix          | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/google-cloud-bigquery/default.nix b/pkgs/development/python-modules/google-cloud-bigquery/default.nix
index e53652bb3c38..7dc93f48590b 100644
--- a/pkgs/development/python-modules/google-cloud-bigquery/default.nix
+++ b/pkgs/development/python-modules/google-cloud-bigquery/default.nix
@@ -108,6 +108,7 @@ buildPythonPackage rec {
     "test_list_rows_scalars"
     "test_list_rows_scalars_extreme"
     "test_session"
+    "test_to_arrow_query_with_empty_result"
 
     # Mocking of _ensure_bqstorage_client fails
     "test_to_arrow_ensure_bqstorage_client_wo_bqstorage"
@@ -131,6 +132,9 @@ buildPythonPackage rec {
     "tests/system/test_job_retry.py"
     "tests/system/test_pandas.py"
     "tests/system/test_query.py"
+
+    # ModuleNotFoundError: No module named 'google.cloud.resourcemanager_v3'
+    "tests/system/test_client.py"
   ];
 
   pythonImportsCheck = [
