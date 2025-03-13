From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] python313Packages.pip-tools: disable failing tests
Date: Thu, 13 Mar 2025 18:13:06 +0000
Message-ID: <389579.patch.ef631cf20cb6@nixpkgs.nixlore.dev>
In-Reply-To: <389579@nixpkgs.nixlore.dev>
References: <389579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389579/commits/ef631cf20cb643d116e86275026292a796eb039c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are due to the pip 25.0 update.
---
 .../python-modules/pip-tools/default.nix      | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pip-tools/default.nix b/pkgs/development/python-modules/pip-tools/default.nix
index 9d44c2e383e0..b5491d6e3474 100644
--- a/pkgs/development/python-modules/pip-tools/default.nix
+++ b/pkgs/development/python-modules/pip-tools/default.nix
@@ -20,7 +20,7 @@
 buildPythonPackage rec {
   pname = "pip-tools";
   version = "7.4.1";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
@@ -31,9 +31,9 @@ buildPythonPackage rec {
 
   patches = [ ./fix-setup-py-bad-syntax-detection.patch ];
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [ setuptools-scm ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     build
     click
     pep517
@@ -68,6 +68,19 @@ buildPythonPackage rec {
     "test_cli_compile_all_extras_with_multiple_packages"
     # Deprecations
     "test_error_in_pyproject_toml"
+
+    # pip 25.0 compat issues
+    # https://github.com/jazzband/pip-tools/issues/2112
+    # requirement doesn't end with semicolon
+    "test_resolver"
+    "test_resolver__custom_unsafe_deps"
+    # constraints.txt is now in a tmpdir
+    "test_preserve_via_requirements_constrained_dependencies_when_run_twice"
+    "test_annotate_option"
+    # TypeError("'<' not supported between instances of 'InstallationCandidate' and 'InstallationCandidate'")>.exit_code
+    "test_no_candidates"
+    "test_no_candidates_pre"
+    "test_failure_of_legacy_resolver_prompts_for_backtracking"
   ];
 
   pythonImportsCheck = [ "piptools" ];
