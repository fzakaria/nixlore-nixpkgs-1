From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python313Packages.hypothesis: 6.130.5 -> 6.130.12
Date: Wed, 09 Apr 2025 12:25:50 +0000
Message-ID: <397356.patch.1b4f92edec70@nixpkgs.nixlore.dev>
In-Reply-To: <397356@nixpkgs.nixlore.dev>
References: <397356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397356/commits/1b4f92edec70d39b42f40472c4d30e8ccd9767c0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hypothesis.readthedocs.io/en/latest/changes.html#v6-130-12
---
 pkgs/development/python-modules/hypothesis/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/hypothesis/default.nix b/pkgs/development/python-modules/hypothesis/default.nix
index ec1789335fab..1bf8fa98be5e 100644
--- a/pkgs/development/python-modules/hypothesis/default.nix
+++ b/pkgs/development/python-modules/hypothesis/default.nix
@@ -24,7 +24,7 @@
 
 buildPythonPackage rec {
   pname = "hypothesis";
-  version = "6.130.5";
+  version = "6.130.12";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -33,7 +33,7 @@ buildPythonPackage rec {
     owner = "HypothesisWorks";
     repo = "hypothesis";
     rev = "hypothesis-python-${version}";
-    hash = "sha256-PJx8Mf+OUmZ6GgLBKesKdFs09avxtGtU96ejAVznFNQ=";
+    hash = "sha256-6p7OCjeZKZJ+3MDfdi+9XffET95pXGC6nzhTiMiEVQA=";
   };
 
   # I tried to package sphinx-selective-exclude, but it throws
@@ -80,6 +80,8 @@ buildPythonPackage rec {
       "test_uses_cached_charmap"
       # fails if builder is too slow
       "test_can_run_with_no_db"
+      # calls script with the naked interpreter
+      "test_constants_from_running_file"
     ]
     ++ lib.optionals (pythonOlder "3.10") [
       # not sure why these tests fail with only 3.9
@@ -88,7 +90,9 @@ buildPythonPackage rec {
       "test_assume_has_status_reason"
       "test_observability_captures_stateful_reprs"
     ]
-    ++ lib.optionals (pythonAtLeast "3.13") [
+    ++ lib.optionals (pythonAtLeast "3.12") [
+      # AssertionError: assert [b'def      \...   f(): pass'] == [b'def\\', b'    f(): pass']
+      # https://github.com/HypothesisWorks/hypothesis/issues/4355
       "test_clean_source"
     ];
 
