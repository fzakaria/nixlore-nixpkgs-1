From: "Rhys-T" <108157737+Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] noBrokenSymlinks: use `lib.optionalAttrs` instead of `meta.badPlatforms`
Date: Sun, 09 Feb 2025 17:45:47 +0000
Message-ID: <380683.patch.0354b63bf932@nixpkgs.nixlore.dev>
In-Reply-To: <380683@nixpkgs.nixlore.dev>
References: <380683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380683/commits/0354b63bf9325b0deadba0c1f5cfdf80da88e624
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having unbuildable tests in the attrset makes it difficult to ask Nix to
build all the working ones at once. See discussion in #380683. So
instead of flagging them, let's just remove them entirely.
---
 pkgs/test/stdenv/no-broken-symlinks.nix | 184 +++++++++++-------------
 1 file changed, 81 insertions(+), 103 deletions(-)

diff --git a/pkgs/test/stdenv/no-broken-symlinks.nix b/pkgs/test/stdenv/no-broken-symlinks.nix
index b50034b78b71..af23373c5630 100644
--- a/pkgs/test/stdenv/no-broken-symlinks.nix
+++ b/pkgs/test/stdenv/no-broken-symlinks.nix
@@ -19,9 +19,8 @@ let
 
   # Some platforms implement permissions for symlinks, while others - including Linux - ignore them.
   # As a result, testing this hook's handling of unreadable symlinks requires careful attention to
-  # which kind of platform we're on. See the comments by `meta.badPlatforms` below for details.
-  platformsWithSymlinkPermissions = with lib.platforms; darwin ++ freebsd ++ netbsd ++ openbsd;
-  platformsWithoutSymlinkPermissions = lib.subtractLists platformsWithSymlinkPermissions lib.platforms.all;
+  # which kind of platform we're on. See the comments by `lib.optionalAttrs` below for details.
+  hasSymlinkPermissions = with stdenv.hostPlatform; isDarwin || isBSD;
   mkUnreadableSymlink = absolute: ''
     touch "$out/unreadable-symlink-target"
     (
@@ -44,11 +43,10 @@ let
       name,
       commands ? [ ],
       derivationArgs ? { },
-      meta ? { },
     }:
     stdenv.mkDerivation (
       {
-        inherit name meta;
+        inherit name;
         strictDeps = true;
         dontUnpack = true;
         dontPatch = true;
@@ -145,60 +143,6 @@ in
     derivationArgs.dontCheckForBrokenSymlinks = true;
   };
 
-  fail-unreadable-symlink-relative =
-    runCommand "fail-unreadable-symlink-relative"
-      {
-        failed = testBuildFailure (testBuilder {
-          name = "fail-unreadable-symlink-relative-inner";
-          commands = [ (mkUnreadableSymlink false) ];
-        });
-
-        # Skip test if symlink permissions are not supported, since the hook won't have anything to report.
-        meta.badPlatforms = platformsWithoutSymlinkPermissions;
-      }
-      ''
-        (( 1 == "$(cat "$failed/testBuildFailure.exit")" ))
-        grep -F 'found 0 dangling symlinks, 0 reflexive symlinks and 1 unreadable symlinks' "$failed/testBuildFailure.log"
-        touch $out
-      '';
-
-  pass-unreadable-symlink-relative-allowed = testBuilder {
-    name = "pass-unreadable-symlink-relative-allowed";
-    commands = [ (mkUnreadableSymlink false) ];
-    derivationArgs.dontCheckForBrokenSymlinks = true;
-
-    # This test will break on platforms that use symlink permissions, because even though this hook will be okay, later ones will error out.
-    # It should be safe to run on other platforms, just to make sure the hook isn't completely broken. It won't have anything to report, though.
-    meta.badPlatforms = platformsWithSymlinkPermissions;
-  };
-
-  fail-unreadable-symlink-absolute =
-    runCommand "fail-unreadable-symlink-absolute"
-      {
-        failed = testBuildFailure (testBuilder {
-          name = "fail-unreadable-symlink-absolute-inner";
-          commands = [ (mkUnreadableSymlink true) ];
-        });
-
-        # Skip test if symlink permissions are not supported, since the hook won't have anything to report.
-        meta.badPlatforms = platformsWithoutSymlinkPermissions;
-      }
-      ''
-        (( 1 == "$(cat "$failed/testBuildFailure.exit")" ))
-        grep -F 'found 0 dangling symlinks, 0 reflexive symlinks and 1 unreadable symlinks' "$failed/testBuildFailure.log"
-        touch $out
-      '';
-
-  pass-unreadable-symlink-absolute-allowed = testBuilder {
-    name = "pass-unreadable-symlink-absolute-allowed";
-    commands = [ (mkUnreadableSymlink true) ];
-    derivationArgs.dontCheckForBrokenSymlinks = true;
-
-    # This test will break on platforms that use symlink permissions, because even though this hook will be okay, later ones will error out.
-    # It should be safe to run on other platforms, just to make sure the hook isn't completely broken. It won't have anything to report, though.
-    meta.badPlatforms = platformsWithSymlinkPermissions;
-  };
-
   # Leave the unreadable symlink out of the combined 'broken' test since it doesn't work on all platforms.
   fail-broken-symlinks-relative =
     runCommand "fail-broken-symlinks-relative"
@@ -254,6 +198,58 @@ in
 
   # The `all-broken` tests include unreadable symlinks along with the other kinds of broken links.
   # They should be run/skipped on the same sets platforms as the corresponding `unreadable` tests.
+  # See below.
+
+  pass-valid-symlink-relative = testBuilder {
+    name = "pass-valid-symlink-relative";
+    commands = [ (mkValidSymlink false) ];
+  };
+
+  pass-valid-symlink-absolute = testBuilder {
+    name = "pass-valid-symlink-absolute";
+    commands = [ (mkValidSymlink true) ];
+  };
+
+  pass-valid-symlink-outside-nix-store-relative = testBuilder {
+    name = "pass-valid-symlink-outside-nix-store-relative";
+    commands = [ (mkValidSymlinkOutsideNixStore false) ];
+  };
+
+  pass-valid-symlink-outside-nix-store-absolute = testBuilder {
+    name = "pass-valid-symlink-outside-nix-store-absolute";
+    commands = [ (mkValidSymlinkOutsideNixStore true) ];
+  };
+}
+# Skip these tests if symlink permissions are not supported, since the hook won't have anything to report.
+// lib.optionalAttrs hasSymlinkPermissions {
+  fail-unreadable-symlink-relative =
+    runCommand "fail-unreadable-symlink-relative"
+      {
+        failed = testBuildFailure (testBuilder {
+          name = "fail-unreadable-symlink-relative-inner";
+          commands = [ (mkUnreadableSymlink false) ];
+        });
+      }
+      ''
+        (( 1 == "$(cat "$failed/testBuildFailure.exit")" ))
+        grep -F 'found 0 dangling symlinks, 0 reflexive symlinks and 1 unreadable symlinks' "$failed/testBuildFailure.log"
+        touch $out
+      '';
+
+  fail-unreadable-symlink-absolute =
+    runCommand "fail-unreadable-symlink-absolute"
+      {
+        failed = testBuildFailure (testBuilder {
+          name = "fail-unreadable-symlink-absolute-inner";
+          commands = [ (mkUnreadableSymlink true) ];
+        });
+      }
+      ''
+        (( 1 == "$(cat "$failed/testBuildFailure.exit")" ))
+        grep -F 'found 0 dangling symlinks, 0 reflexive symlinks and 1 unreadable symlinks' "$failed/testBuildFailure.log"
+        touch $out
+      '';
+
   fail-all-broken-symlinks-relative =
     runCommand "fail-all-broken-symlinks-relative"
       {
@@ -265,9 +261,6 @@ in
             (mkUnreadableSymlink false)
           ];
         });
-
-        # Skip test if symlink permissions are not supported, since the hook won't have anything to report.
-        meta.badPlatforms = platformsWithoutSymlinkPermissions;
       }
       ''
         (( 1 == "$(cat "$failed/testBuildFailure.exit")" ))
@@ -278,20 +271,6 @@ in
         touch $out
       '';
 
-  pass-all-broken-symlinks-relative-allowed = testBuilder {
-    name = "pass-all-broken-symlinks-relative-allowed";
-    commands = [
-      (mkDanglingSymlink false)
-      (mkReflexiveSymlink false)
-      (mkUnreadableSymlink false)
-    ];
-    derivationArgs.dontCheckForBrokenSymlinks = true;
-
-    # This test will break on platforms that use symlink permissions, because even though this hook will be okay, later ones will error out.
-    # It should be safe to run on other platforms, just to make sure the hook isn't completely broken. It won't have anything to report, though.
-    meta.badPlatforms = platformsWithSymlinkPermissions;
-  };
-
   fail-all-broken-symlinks-absolute =
     runCommand "fail-all-broken-symlinks-absolute"
       {
@@ -303,9 +282,6 @@ in
             (mkUnreadableSymlink true)
           ];
         });
-
-        # Skip test if symlink permissions are not supported, since the hook won't have anything to report.
-        meta.badPlatforms = platformsWithoutSymlinkPermissions;
       }
       ''
         (( 1 == "$(cat "$failed/testBuildFailure.exit")" ))
@@ -316,6 +292,32 @@ in
         touch $out
       '';
 
+}
+# These tests will break on platforms that do use symlink permissions, because even though this hook will be okay, later ones will error out.
+# They should be safe to run on other platforms, just to make sure the hook isn't completely broken. It won't have anything to report, though.
+// lib.optionalAttrs (!hasSymlinkPermissions) {
+  pass-unreadable-symlink-relative-allowed = testBuilder {
+    name = "pass-unreadable-symlink-relative-allowed";
+    commands = [ (mkUnreadableSymlink false) ];
+    derivationArgs.dontCheckForBrokenSymlinks = true;
+  };
+
+  pass-unreadable-symlink-absolute-allowed = testBuilder {
+    name = "pass-unreadable-symlink-absolute-allowed";
+    commands = [ (mkUnreadableSymlink true) ];
+    derivationArgs.dontCheckForBrokenSymlinks = true;
+  };
+
+  pass-all-broken-symlinks-relative-allowed = testBuilder {
+    name = "pass-all-broken-symlinks-relative-allowed";
+    commands = [
+      (mkDanglingSymlink false)
+      (mkReflexiveSymlink false)
+      (mkUnreadableSymlink false)
+    ];
+    derivationArgs.dontCheckForBrokenSymlinks = true;
+  };
+
   pass-all-broken-symlinks-absolute-allowed = testBuilder {
     name = "pass-all-broken-symlinks-absolute-allowed";
     commands = [
@@ -324,29 +326,5 @@ in
       (mkUnreadableSymlink true)
     ];
     derivationArgs.dontCheckForBrokenSymlinks = true;
-
-    # This test will break on platforms that use symlink permissions, because even though this hook will be okay, later ones will error out.
-    # It should be safe to run on other platforms, just to make sure the hook isn't completely broken. It won't have anything to report, though.
-    meta.badPlatforms = platformsWithSymlinkPermissions;
-  };
-
-  pass-valid-symlink-relative = testBuilder {
-    name = "pass-valid-symlink-relative";
-    commands = [ (mkValidSymlink false) ];
-  };
-
-  pass-valid-symlink-absolute = testBuilder {
-    name = "pass-valid-symlink-absolute";
-    commands = [ (mkValidSymlink true) ];
-  };
-
-  pass-valid-symlink-outside-nix-store-relative = testBuilder {
-    name = "pass-valid-symlink-outside-nix-store-relative";
-    commands = [ (mkValidSymlinkOutsideNixStore false) ];
-  };
-
-  pass-valid-symlink-outside-nix-store-absolute = testBuilder {
-    name = "pass-valid-symlink-outside-nix-store-absolute";
-    commands = [ (mkValidSymlinkOutsideNixStore true) ];
   };
 }
