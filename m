From: "Raphael Borun Das Gupta" <git@raphael.dasgupta.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-rerunfailures: 14.0 -> 15.0
Date: Mon, 25 Nov 2024 00:46:08 +0000
Message-ID: <358855.patch.10562ef16a14@nixpkgs.nixlore.dev>
In-Reply-To: <358855@nixpkgs.nixlore.dev>
References: <358855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358855/commits/10562ef16a14b16d83b79c5b2597c31f12e1b2b7
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytest-rerunfailures/default.nix              | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-rerunfailures/default.nix b/pkgs/development/python-modules/pytest-rerunfailures/default.nix
index 751532baa6aa..dbd2d5b20171 100644
--- a/pkgs/development/python-modules/pytest-rerunfailures/default.nix
+++ b/pkgs/development/python-modules/pytest-rerunfailures/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "pytest-rerunfailures";
-  version = "14.0";
+  version = "15.0";
   format = "pyproject";
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-SkALy808ekrRUauK+sEj2Q7KOr4n+Ycl3E2XAoh9LpI=";
+    hash = "sha256-LZrHuvWfTBOscwtH9vqA51XRugWB2kXOMLcvs1QrRHQ=";
   };
 
   build-system = [ setuptools ];
@@ -29,15 +29,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  disabledTests = [
-    # https://github.com/pytest-dev/pytest-rerunfailures/issues/267
-    "test_run_session_teardown_once_after_reruns"
-    "test_exception_matches_rerun_except_query"
-    "test_exception_not_match_rerun_except_query"
-    "test_exception_matches_only_rerun_query"
-    "test_exception_match_only_rerun_in_dual_query"
-  ];
-
   meta = with lib; {
     description = "Pytest plugin to re-run tests to eliminate flaky failures";
     homepage = "https://github.com/pytest-dev/pytest-rerunfailures";
