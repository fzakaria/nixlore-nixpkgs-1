From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] systemd: Add functions.escapeSystemdExecArg[s]
Date: Wed, 08 Jan 2025 15:34:31 +0000
Message-ID: <372170.patch.b915f0c5c030@nixpkgs.nixlore.dev>
In-Reply-To: <372170@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170/commits/b915f0c5c0307c82f7834d683cf81414ce73d01b
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it available outside the NixOS `utils` context.
---
 nixos/lib/utils.nix                           | 26 +--------
 pkgs/os-specific/linux/systemd/default.nix    | 11 ++++
 .../linux/systemd/functions/default.nix       | 55 +++++++++++++++++++
 .../linux/systemd/functions/test.nix          | 23 ++++++++
 4 files changed, 90 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/os-specific/linux/systemd/functions/default.nix
 create mode 100644 pkgs/os-specific/linux/systemd/functions/test.nix

diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
index 251e0460dd03..f0af7b30dec6 100644
--- a/nixos/lib/utils.nix
+++ b/nixos/lib/utils.nix
@@ -119,31 +119,7 @@ let
         )
       );
 
-    # Quotes an argument for use in Exec* service lines.
-    # systemd accepts "-quoted strings with escape sequences, toJSON produces
-    # a subset of these.
-    # Additionally we escape % to disallow expansion of % specifiers. Any lone ;
-    # in the input will be turned it ";" and thus lose its special meaning.
-    # Every $ is escaped to $$, this makes it unnecessary to disable environment
-    # substitution for the directive.
-    escapeSystemdExecArg =
-      arg:
-      let
-        s =
-          if isPath arg then
-            "${arg}"
-          else if isString arg then
-            arg
-          else if isInt arg || isFloat arg || isDerivation arg then
-            toString arg
-          else
-            throw "escapeSystemdExecArg only allows strings, paths, numbers and derivations";
-      in
-      replaceStrings [ "%" "$" ] [ "%%" "$$" ] (toJSON s);
-
-    # Quotes a list of arguments into a single string for use in a Exec*
-    # line.
-    escapeSystemdExecArgs = concatMapStringsSep " " escapeSystemdExecArg;
+    inherit (config.systemd.package.functions) escapeSystemdExecArg escapeSystemdExecArgs;
 
     # Returns a system path for a given shell package
     toShellPath =
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 10808bda7b27..bf0ae846cac2 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -897,6 +897,11 @@ stdenv.mkDerivation (finalAttrs: {
     # needed - and therefore `interfaceVersion` should be incremented.
     interfaceVersion = 2;
 
+    functions = import ./functions/default.nix {
+      inherit lib;
+      systemd = finalAttrs.finalPackage;
+    };
+
     inherit
       withBootloader
       withCryptsetup
@@ -1022,6 +1027,12 @@ stdenv.mkDerivation (finalAttrs: {
           pkgsCross.${systemString}.systemd;
 
         pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+        functions = import ./functions/test.nix {
+          inherit lib;
+          systemd = finalAttrs.finalPackage;
+          ok = buildPackages.emptyFile;
+        };
       };
   };
 
diff --git a/pkgs/os-specific/linux/systemd/functions/default.nix b/pkgs/os-specific/linux/systemd/functions/default.nix
new file mode 100644
index 000000000000..a61670c1c9e5
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/functions/default.nix
@@ -0,0 +1,55 @@
+/**
+  Build the `systemd.functions` library (where `systemd` is the package)
+*/
+{ lib, systemd }:
+let
+  inherit (lib)
+    concatMapStringsSep
+    isDerivation
+    isFloat
+    isInt
+    isPath
+    isString
+    replaceStrings
+    ;
+  inherit (builtins)
+    toJSON
+    ;
+
+  /**
+    Quotes an argument for use in `Exec*` service lines.
+    Additionally we escape `%` to disallow expansion of `%` specifiers. Any lone `;`
+    in the input will be turned into `";"` and thus lose its special meaning.
+    Every `$` is escaped to `$$`, this makes it unnecessary to disable environment
+    substitution for the directive.
+  */
+  escapeSystemdExecArg =
+    arg:
+    let
+      s =
+        if isPath arg then
+          "${arg}"
+        else if isString arg then
+          arg
+        else if isInt arg || isFloat arg || isDerivation arg then
+          toString arg
+        else
+          throw "escapeSystemdExecArg only allows strings, paths, numbers and derivations";
+    in
+    # systemd accepts "-quoted strings with escape sequences, toJSON produces
+    # a subset of these.
+    replaceStrings [ "%" "$" ] [ "%%" "$$" ] (toJSON s);
+
+  /**
+    Quotes a list of arguments into a single string for use in a Exec* line.
+  */
+  escapeSystemdExecArgs = concatMapStringsSep " " escapeSystemdExecArg;
+in
+# Instead of requiring v2, we can make this library conditional on the version as needed.
+assert systemd.interfaceVersion == 2;
+{
+  inherit
+    escapeSystemdExecArg
+    escapeSystemdExecArgs
+    ;
+}
diff --git a/pkgs/os-specific/linux/systemd/functions/test.nix b/pkgs/os-specific/linux/systemd/functions/test.nix
new file mode 100644
index 000000000000..236c18545cb0
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/functions/test.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  systemd,
+  ok,
+}:
+
+# This function is also tested in nixosTests.systemd-escaping
+assert systemd.functions.escapeSystemdExecArg "hi" == ''"hi"'';
+assert systemd.functions.escapeSystemdExecArg "hi there" == ''"hi there"'';
+assert systemd.functions.escapeSystemdExecArg ''"hi there"'' == ''"\"hi there\""'';
+assert systemd.functions.escapeSystemdExecArg ''"%$'' == ''"\"%%$$"'';
+assert
+  systemd.functions.escapeSystemdExecArgs [
+    "hi"
+    "there"
+  ] == ''"hi" "there"'';
+assert
+  systemd.functions.escapeSystemdExecArgs [
+    "hi"
+    "%"
+    "there"
+  ] == ''"hi" "%%" "there"'';
+ok
