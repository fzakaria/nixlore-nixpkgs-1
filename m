From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] unblob: use disabledTests
Date: Sun, 13 Jul 2025 08:57:07 +0000
Message-ID: <424782.patch.7bca6ea942af@nixpkgs.nixlore.dev>
In-Reply-To: <424782@nixpkgs.nixlore.dev>
References: <424782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424782/commits/7bca6ea942af89cae0d1c5a8477cbdbd5dcd5f27
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

disabledTests no longer Bash-expand as array elements
and thus no longer swallow parameters between square brackets.
---
 pkgs/by-name/un/unblob/package.nix | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/un/unblob/package.nix b/pkgs/by-name/un/unblob/package.nix
index c5393e37f379..769c73c26424 100644
--- a/pkgs/by-name/un/unblob/package.nix
+++ b/pkgs/by-name/un/unblob/package.nix
@@ -123,18 +123,14 @@ python3.pkgs.buildPythonApplication rec {
 
   versionCheckProgramArg = "--version";
 
-  pytestFlagsArray =
-    let
-      # `disabledTests` swallows the parameters between square brackets
-      disabled = [
-        # https://github.com/tytso/e2fsprogs/issues/152
-        "test_all_handlers[filesystem.extfs]"
-      ];
-    in
-    [
-      "--no-cov"
-      "-k 'not ${lib.concatStringsSep " and not " disabled}'"
-    ];
+  pytestFlags = [
+    "--no-cov"
+  ];
+
+  disabledTests = [
+    # https://github.com/tytso/e2fsprogs/issues/152
+    "test_all_handlers[filesystem.extfs]"
+  ];
 
   passthru = {
     updateScript = gitUpdater { };
