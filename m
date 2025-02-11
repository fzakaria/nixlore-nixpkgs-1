From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.aocd: fix build
Date: Tue, 11 Feb 2025 13:16:41 +0000
Message-ID: <381160.patch.320ebb3f9657@nixpkgs.nixlore.dev>
In-Reply-To: <381160@nixpkgs.nixlore.dev>
References: <381160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381160/commits/320ebb3f96579dfa5bf2a8c8400d98016d94faf7
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aocd/default.nix           | 53 ++++---------------
 1 file changed, 10 insertions(+), 43 deletions(-)

diff --git a/pkgs/development/python-modules/aocd/default.nix b/pkgs/development/python-modules/aocd/default.nix
index 88aa990fb644..d8a5ffd3cc30 100644
--- a/pkgs/development/python-modules/aocd/default.nix
+++ b/pkgs/development/python-modules/aocd/default.nix
@@ -9,6 +9,7 @@
   pook,
   pytest-freezegun,
   pytest-mock,
+  pytest-cov-stub,
   pytest-raisin,
   pytest-socket,
   pytestCheckHook,
@@ -36,9 +37,9 @@ buildPythonPackage rec {
     hash = "sha256-xR9CfyOUsKSSA/1zYi6kCK3oAaX6Kd625mKMWI+ZFMA=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     aocd-example-parser
     beautifulsoup4
     pebble
@@ -57,56 +58,22 @@ buildPythonPackage rec {
     pytest-raisin
     pytest-socket
     pytestCheckHook
+    pytest-cov-stub
     requests-mock
   ];
 
-  # Too many failing tests
-  preCheck = "rm pytest.ini";
-
-  disabledTests = [
-    "test_results"
-    "test_results_xmas"
-    "test_run_error"
-    "test_run_and_autosubmit"
-    "test_run_and_no_autosubmit"
-    "test_load_input_from_file"
-    "test_examples_cache" # IndexError: list index out of range
-    "test_example_partial" # ValueError: not enough values to unpack (expected 1, got 0)
-    "test_run_against_examples" # AssertionError: assert '2022/25 - The Puzzle Title' in ''
-    "test_aocd_no_examples" # SystemExit: 2
-    "test_aocd_examples" # SystemExit: 2
-    "test_aoce" # SystemExit: 1
-
-    # TypeError: sequence item 0: expected str instance, bool found
-    # Likely because they use `pook.get` to get a webpage
-    "test_submit_prevents_bad_guesses_too_high"
-    "test_submit_prevents_bad_guesses_too_low"
-    "test_submit_prevents_bad_guesses_known_incorrect"
-    "test_submit_correct_answer"
-    "test_correct_submit_reopens_browser_on_answer_page"
-    "test_server_error"
-    "test_submit_when_already_solved"
-    "test_submitted_too_recently_autoretry"
-    "test_submitted_too_recently_autoretry_quiet"
-    "test_submit_when_submitted_too_recently_no_autoretry"
-    "test_submit_wrong_answer "
-    "test_correct_submit_records_good_answer"
-    "test_submits_for_partb_when_already_submitted_parta"
-    "test_submit_when_parta_solved_but_answer_unsaved"
-    "test_submit_saves_both_answers_if_possible"
-    "test_submit_puts_level1_by_default"
-    "test_cannot_submit_same_bad_answer_twice"
-    "test_submit_float_warns"
+  pytestFlagsArray = [
+    "tests/"
   ];
 
   pythonImportsCheck = [ "aocd" ];
 
-  meta = with lib; {
+  meta = {
     description = "Get your Advent of Code data with a single import statement";
     homepage = "https://github.com/wimglenn/advent-of-code-data";
     changelog = "https://github.com/wimglenn/advent-of-code-data/releases/tag/${src.tag}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ aadibajpai ];
-    platforms = platforms.unix;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aadibajpai ];
+    platforms = lib.platforms.unix;
   };
 }
