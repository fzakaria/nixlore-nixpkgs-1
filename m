From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] Revert "systemd: Add functions.escapeSystemdExecArg[s]"
Date: Wed, 08 Jan 2025 15:34:40 +0000
Message-ID: <372170.patch.d20a57494868@nixpkgs.nixlore.dev>
In-Reply-To: <372170@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170/commits/d20a5749486886032aedec736311e4c3d29a48c7
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 121c0d9efad7cf74ccc70ce3e69763e9a8822f3b.
---
 nixos/lib/utils.nix                           | 26 ++++++++-
 pkgs/os-specific/linux/systemd/default.nix    | 11 ----
 .../linux/systemd/functions/default.nix       | 55 -------------------
 .../linux/systemd/functions/test.nix          | 23 --------
 4 files changed, 25 insertions(+), 90 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/systemd/functions/default.nix
 delete mode 100644 pkgs/os-specific/linux/systemd/functions/test.nix

diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
index f0af7b30dec6..251e0460dd03 100644
--- a/nixos/lib/utils.nix
+++ b/nixos/lib/utils.nix
@@ -119,7 +119,31 @@ let
         )
       );
 
-    inherit (config.systemd.package.functions) escapeSystemdExecArg escapeSystemdExecArgs;
+    # Quotes an argument for use in Exec* service lines.
+    # systemd accepts "-quoted strings with escape sequences, toJSON produces
+    # a subset of these.
+    # Additionally we escape % to disallow expansion of % specifiers. Any lone ;
+    # in the input will be turned it ";" and thus lose its special meaning.
+    # Every $ is escaped to $$, this makes it unnecessary to disable environment
+    # substitution for the directive.
+    escapeSystemdExecArg =
+      arg:
+      let
+        s =
+          if isPath arg then
+            "${arg}"
+          else if isString arg then
+            arg
+          else if isInt arg || isFloat arg || isDerivation arg then
+            toString arg
+          else
+            throw "escapeSystemdExecArg only allows strings, paths, numbers and derivations";
+      in
+      replaceStrings [ "%" "$" ] [ "%%" "$$" ] (toJSON s);
+
+    # Quotes a list of arguments into a single string for use in a Exec*
+    # line.
+    escapeSystemdExecArgs = concatMapStringsSep " " escapeSystemdExecArg;
 
     # Returns a system path for a given shell package
     toShellPath =
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index bf0ae846cac2..10808bda7b27 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -897,11 +897,6 @@ stdenv.mkDerivation (finalAttrs: {
     # needed - and therefore `interfaceVersion` should be incremented.
     interfaceVersion = 2;
 
-    functions = import ./functions/default.nix {
-      inherit lib;
-      systemd = finalAttrs.finalPackage;
-    };
-
     inherit
       withBootloader
       withCryptsetup
@@ -1027,12 +1022,6 @@ stdenv.mkDerivation (finalAttrs: {
           pkgsCross.${systemString}.systemd;
 
         pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-
-        functions = import ./functions/test.nix {
-          inherit lib;
-          systemd = finalAttrs.finalPackage;
-          ok = buildPackages.emptyFile;
-        };
       };
   };
 
diff --git a/pkgs/os-specific/linux/systemd/functions/default.nix b/pkgs/os-specific/linux/systemd/functions/default.nix
deleted file mode 100644
index a61670c1c9e5..000000000000
--- a/pkgs/os-specific/linux/systemd/functions/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-/**
-  Build the `systemd.functions` library (where `systemd` is the package)
-*/
-{ lib, systemd }:
-let
-  inherit (lib)
-    concatMapStringsSep
-    isDerivation
-    isFloat
-    isInt
-    isPath
-    isString
-    replaceStrings
-    ;
-  inherit (builtins)
-    toJSON
-    ;
-
-  /**
-    Quotes an argument for use in `Exec*` service lines.
-    Additionally we escape `%` to disallow expansion of `%` specifiers. Any lone `;`
-    in the input will be turned into `";"` and thus lose its special meaning.
-    Every `$` is escaped to `$$`, this makes it unnecessary to disable environment
-    substitution for the directive.
-  */
-  escapeSystemdExecArg =
-    arg:
-    let
-      s =
-        if isPath arg then
-          "${arg}"
-        else if isString arg then
-          arg
-        else if isInt arg || isFloat arg || isDerivation arg then
-          toString arg
-        else
-          throw "escapeSystemdExecArg only allows strings, paths, numbers and derivations";
-    in
-    # systemd accepts "-quoted strings with escape sequences, toJSON produces
-    # a subset of these.
-    replaceStrings [ "%" "$" ] [ "%%" "$$" ] (toJSON s);
-
-  /**
-    Quotes a list of arguments into a single string for use in a Exec* line.
-  */
-  escapeSystemdExecArgs = concatMapStringsSep " " escapeSystemdExecArg;
-in
-# Instead of requiring v2, we can make this library conditional on the version as needed.
-assert systemd.interfaceVersion == 2;
-{
-  inherit
-    escapeSystemdExecArg
-    escapeSystemdExecArgs
-    ;
-}
diff --git a/pkgs/os-specific/linux/systemd/functions/test.nix b/pkgs/os-specific/linux/systemd/functions/test.nix
deleted file mode 100644
index 236c18545cb0..000000000000
--- a/pkgs/os-specific/linux/systemd/functions/test.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  lib,
-  systemd,
-  ok,
-}:
-
-# This function is also tested in nixosTests.systemd-escaping
-assert systemd.functions.escapeSystemdExecArg "hi" == ''"hi"'';
-assert systemd.functions.escapeSystemdExecArg "hi there" == ''"hi there"'';
-assert systemd.functions.escapeSystemdExecArg ''"hi there"'' == ''"\"hi there\""'';
-assert systemd.functions.escapeSystemdExecArg ''"%$'' == ''"\"%%$$"'';
-assert
-  systemd.functions.escapeSystemdExecArgs [
-    "hi"
-    "there"
-  ] == ''"hi" "there"'';
-assert
-  systemd.functions.escapeSystemdExecArgs [
-    "hi"
-    "%"
-    "there"
-  ] == ''"hi" "%%" "there"'';
-ok
