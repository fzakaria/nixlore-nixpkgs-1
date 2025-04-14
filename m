From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] snakemake: 8.29.2 -> 9.1.10
Date: Mon, 14 Apr 2025 03:11:16 +0000
Message-ID: <398494.patch.bf73b43d65d4@nixpkgs.nixlore.dev>
In-Reply-To: <398494@nixpkgs.nixlore.dev>
References: <398494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398494/commits/bf73b43d65d40a8457500de63a9be25052127bb3
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snakemake/package.nix | 33 +++++++++++++++++++++++----
 1 file changed, 28 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sn/snakemake/package.nix b/pkgs/by-name/sn/snakemake/package.nix
index b3d49ae7bc86..7444d183d82d 100644
--- a/pkgs/by-name/sn/snakemake/package.nix
+++ b/pkgs/by-name/sn/snakemake/package.nix
@@ -10,14 +10,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "snakemake";
-  version = "8.29.2";
+  version = "9.1.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "snakemake";
     repo = "snakemake";
     tag = "v${version}";
-    hash = "sha256-69NsbfHF29l92gwO8If9vp8Cdjac3BnO+hbY3b2bZ8E=";
+    hash = "sha256-saEfclp6cRcBBUv/ssszr9Q8PGPapkSsjDwTUP9XOhg=";
   };
 
   postPatch = ''
@@ -25,13 +25,13 @@ python3Packages.buildPythonApplication rec {
     substituteInPlace tests/common.py \
       --replace-fail 'os.environ["PYTHONPATH"] = os.getcwd()' "pass" \
       --replace-fail 'del os.environ["PYTHONPATH"]' "pass"
-    substituteInPlace snakemake/unit_tests/__init__.py \
+    substituteInPlace src/snakemake/unit_tests/__init__.py \
       --replace-fail '"unit_tests/templates"' '"'"$PWD"'/snakemake/unit_tests/templates"'
-    substituteInPlace snakemake/assets/__init__.py \
+    substituteInPlace src/snakemake/assets/__init__.py \
       --replace-fail "raise err" "return bytes('err','ascii')"
   '';
 
-  build-system = with python3Packages; [ setuptools ];
+  build-system = with python3Packages; [ setuptools-scm ];
 
   dependencies = with python3Packages; [
     appdirs
@@ -55,6 +55,7 @@ python3Packages.buildPythonApplication rec {
     smart-open
     snakemake-interface-executor-plugins
     snakemake-interface-common
+    snakemake-interface-logger-plugins
     snakemake-interface-storage-plugins
     snakemake-interface-report-plugins
     stopit
@@ -126,6 +127,20 @@ python3Packages.buildPythonApplication rec {
       "test_deploy_sources"
       "test_output_file_cache_storage"
       "test_storage"
+
+      # Tries to access internet
+      "test_report_after_run"
+
+      # Needs stress-ng
+      "test_benchmark"
+      "test_benchmark_jsonl"
+
+      # Needs unshare
+      "test_nodelocal"
+
+      # Requires snakemake-storage-plugin-http
+      "test_keep_local"
+      "test_retrieve"
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # Unclear failure:
@@ -144,6 +159,14 @@ python3Packages.buildPythonApplication rec {
       "test_queue_input_forceall"
       "test_resources_submitted_to_cluster"
       "test_scopes_submitted_to_cluster"
+
+      # Issue with /dev/stderr in sandbox
+      "test_protected_symlink_output"
+
+      # Unclear issue:
+      #   pulp.apis.core.PulpSolverError: Pulp: cannot execute cbc cwd:
+      # but pulp solver is not default
+      "test_access_patterns"
     ];
 
   pythonImportsCheck = [ "snakemake" ];
