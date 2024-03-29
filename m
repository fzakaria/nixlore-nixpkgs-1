From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fix: revert some comments
Date: Fri, 29 Mar 2024 12:34:19 +0000
Message-ID: <299986.patch.b4730c14dfee@nixpkgs.nixlore.dev>
In-Reply-To: <299986@nixpkgs.nixlore.dev>
References: <299986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299986/commits/b4730c14dfeec34f4caf51ac9ae1c4bbadfae577
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix       | 11 +++++------
 lib/kernel.nix        | 10 +---------
 lib/tests/misc.nix    | 16 ++++++++--------
 lib/tests/systems.nix |  2 +-
 4 files changed, 15 insertions(+), 24 deletions(-)

diff --git a/lib/default.nix b/lib/default.nix
index f8eb5a71274b..668c29640f9f 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -1,9 +1,8 @@
-/**
-  Library of low-level helper functions for nix expressions.
-
-  Please implement (mostly) exhaustive unit tests
-  for new functions in `./tests.nix`.
-*/
+/* Library of low-level helper functions for nix expressions.
+ *
+ * Please implement (mostly) exhaustive unit tests
+ * for new functions in `./tests.nix`.
+ */
 let
 
   inherit (import ./fixed-points.nix { inherit lib; }) makeExtensible;
diff --git a/lib/kernel.nix b/lib/kernel.nix
index 94ed4fabbce2..d03d0103a678 100644
--- a/lib/kernel.nix
+++ b/lib/kernel.nix
@@ -16,16 +16,8 @@ in
   unset    = { tristate    = null; optional = false; };
   freeform = x: { freeform = x; optional = false; };
 
-  /**
-    Common patterns/legacy used in common-config/hardened/config.nix
 
-
-    # Inputs
-
-    `version`
-
-    : 1\. Function argument
-  */
+  #  Common patterns/legacy used in common-config/hardened/config.nix
   whenHelpers = version: {
     whenAtLeast = ver: mkIf (versionAtLeast version ver);
     whenOlder   = ver: mkIf (versionOlder version ver);
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 02eb86ab3ecc..f19303fb06f6 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -1,8 +1,12 @@
 /**
   Nix evaluation tests for various lib functions.
 
-  Since these tests are implemented with Nix evaluation, error checking is limited to what `builtins.tryEval` can detect, which is `throw`'s and `abort`'s, without error messages.
-  If you need to test error messages or more complex evaluations, see ./modules.sh, ./sources.sh or ./filesystem.sh as examples.
+  Since these tests are implemented with Nix evaluation,
+  error checking is limited to what `builtins.tryEval` can detect,
+  which is `throw`'s and `abort`'s, without error messages.
+
+  If you need to test error messages or more complex evaluations,
+  `lib/tests/modules.sh`, `lib/tests/sources.sh` or `lib/tests/filesystem.sh` as examples.
 
   To run these tests:
 
@@ -1267,9 +1271,7 @@ runTests {
     '';
   };
 
-  /**
-    right now only invocation check
-  */
+  # right now only invocation check
   testToJSONSimple =
     let val = {
       foobar = [ "baz" 1 2 3 ];
@@ -1280,9 +1282,7 @@ runTests {
       expected = builtins.toJSON val;
   };
 
-  /**
-    right now only invocation check
-  */
+  # right now only invocation check
   testToYAMLSimple =
     let val = {
       list = [ { one = 1; } { two = 2; } ];
diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
index 57777e7fb244..ad0d67e55684 100644
--- a/lib/tests/systems.nix
+++ b/lib/tests/systems.nix
@@ -10,7 +10,7 @@ let
     expected = lib.sort lib.lessThan y;
   };
 
-  /**
+  /*
     Try to convert an elaborated system back to a simple string. If not possible,
     return null. So we have the property:
 
