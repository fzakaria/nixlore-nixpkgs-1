From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] substitute: move to by-name
Date: Tue, 02 Apr 2024 17:18:19 +0000
Message-ID: <301002.patch.6b47ad4ab2dc@nixpkgs.nixlore.dev>
In-Reply-To: <301002@nixpkgs.nixlore.dev>
References: <301002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301002/commits/6b47ad4ab2dc0090b22561875b077442073aea84
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/substitute/substitute.nix | 58 --------------------
 pkgs/build-support/substitute/substitute.sh  | 24 --------
 pkgs/by-name/su/substitute/package.nix       | 58 ++++++++++++++++++++
 pkgs/by-name/su/substitute/substitute.sh     | 24 ++++++++
 pkgs/top-level/all-packages.nix              |  2 -
 5 files changed, 82 insertions(+), 84 deletions(-)
 delete mode 100644 pkgs/build-support/substitute/substitute.nix
 delete mode 100644 pkgs/build-support/substitute/substitute.sh
 create mode 100644 pkgs/by-name/su/substitute/package.nix
 create mode 100644 pkgs/by-name/su/substitute/substitute.sh

diff --git a/pkgs/build-support/substitute/substitute.nix b/pkgs/build-support/substitute/substitute.nix
deleted file mode 100644
index 37233a306840..000000000000
--- a/pkgs/build-support/substitute/substitute.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{ lib, stdenvNoCC }:
-/*
-This is a wrapper around `substitute` in the stdenv.
-
-Attribute arguments:
-- `name` (optional): The name of the resulting derivation
-- `src`: The path to the file to substitute
-- `substitutions`: The list of substitution arguments to pass
-  See https://nixos.org/manual/nixpkgs/stable/#fun-substitute
-- `replacements`: Deprecated version of `substitutions`
-  that doesn't support spaces in arguments.
-
-Example:
-
-```nix
-{ substitute }:
-substitute {
-  src = ./greeting.txt;
-  substitutions = [
-    "--replace"
-    "world"
-    "paul"
-  ];
-}
-```
-
-See ../../test/substitute for tests
-*/
-args:
-
-let
-  name = if args ? name then args.name else baseNameOf (toString args.src);
-  deprecationReplacement = lib.pipe args.replacements [
-    lib.toList
-    (map (lib.splitString " "))
-    lib.concatLists
-    (lib.concatMapStringsSep " " lib.strings.escapeNixString)
-  ];
-  optionalDeprecationWarning =
-    # substitutions is only available starting 24.05.
-    # TODO: Remove support for replacements sometime after the next release
-    lib.warnIf (args ? replacements && lib.isInOldestRelease 2405) ''
-      pkgs.substitute: For "${name}", `replacements` is used, which is deprecated since it doesn't support arguments with spaces. Use `substitutions` instead:
-        substitutions = [ ${deprecationReplacement} ];'';
-in
-optionalDeprecationWarning
-stdenvNoCC.mkDerivation ({
-  inherit name;
-  builder = ./substitute.sh;
-  inherit (args) src;
-  preferLocalBuild = true;
-  allowSubstitutes = false;
-} // args // lib.optionalAttrs (args ? substitutions) {
-  substitutions =
-    assert lib.assertMsg (lib.isList args.substitutions) ''
-      pkgs.substitute: For "${name}", `substitutions` is passed, which is expected to be a list, but it's a ${builtins.typeOf args.substitutions} instead.'';
-    lib.escapeShellArgs args.substitutions;
-})
diff --git a/pkgs/build-support/substitute/substitute.sh b/pkgs/build-support/substitute/substitute.sh
deleted file mode 100644
index d50a82446639..000000000000
--- a/pkgs/build-support/substitute/substitute.sh
+++ /dev/null
@@ -1,24 +0,0 @@
-source $stdenv/setup
-
-args=
-
-target=$out
-if test -n "$dir"; then
-    target=$out/$dir/$name
-    mkdir -p $out/$dir
-fi
-
-substitutionsList=($replacements)
-
-if [[ -v substitutions ]]; then
-    eval "substitutionsList+=($substitutions)"
-fi
-
-substitute $src $target "${substitutionsList[@]}"
-
-if test -n "$isExecutable"; then
-    chmod +x $target
-fi
-
-eval "$postInstall"
-
diff --git a/pkgs/by-name/su/substitute/package.nix b/pkgs/by-name/su/substitute/package.nix
new file mode 100644
index 000000000000..37233a306840
--- /dev/null
+++ b/pkgs/by-name/su/substitute/package.nix
@@ -0,0 +1,58 @@
+{ lib, stdenvNoCC }:
+/*
+This is a wrapper around `substitute` in the stdenv.
+
+Attribute arguments:
+- `name` (optional): The name of the resulting derivation
+- `src`: The path to the file to substitute
+- `substitutions`: The list of substitution arguments to pass
+  See https://nixos.org/manual/nixpkgs/stable/#fun-substitute
+- `replacements`: Deprecated version of `substitutions`
+  that doesn't support spaces in arguments.
+
+Example:
+
+```nix
+{ substitute }:
+substitute {
+  src = ./greeting.txt;
+  substitutions = [
+    "--replace"
+    "world"
+    "paul"
+  ];
+}
+```
+
+See ../../test/substitute for tests
+*/
+args:
+
+let
+  name = if args ? name then args.name else baseNameOf (toString args.src);
+  deprecationReplacement = lib.pipe args.replacements [
+    lib.toList
+    (map (lib.splitString " "))
+    lib.concatLists
+    (lib.concatMapStringsSep " " lib.strings.escapeNixString)
+  ];
+  optionalDeprecationWarning =
+    # substitutions is only available starting 24.05.
+    # TODO: Remove support for replacements sometime after the next release
+    lib.warnIf (args ? replacements && lib.isInOldestRelease 2405) ''
+      pkgs.substitute: For "${name}", `replacements` is used, which is deprecated since it doesn't support arguments with spaces. Use `substitutions` instead:
+        substitutions = [ ${deprecationReplacement} ];'';
+in
+optionalDeprecationWarning
+stdenvNoCC.mkDerivation ({
+  inherit name;
+  builder = ./substitute.sh;
+  inherit (args) src;
+  preferLocalBuild = true;
+  allowSubstitutes = false;
+} // args // lib.optionalAttrs (args ? substitutions) {
+  substitutions =
+    assert lib.assertMsg (lib.isList args.substitutions) ''
+      pkgs.substitute: For "${name}", `substitutions` is passed, which is expected to be a list, but it's a ${builtins.typeOf args.substitutions} instead.'';
+    lib.escapeShellArgs args.substitutions;
+})
diff --git a/pkgs/by-name/su/substitute/substitute.sh b/pkgs/by-name/su/substitute/substitute.sh
new file mode 100644
index 000000000000..d50a82446639
--- /dev/null
+++ b/pkgs/by-name/su/substitute/substitute.sh
@@ -0,0 +1,24 @@
+source $stdenv/setup
+
+args=
+
+target=$out
+if test -n "$dir"; then
+    target=$out/$dir/$name
+    mkdir -p $out/$dir
+fi
+
+substitutionsList=($replacements)
+
+if [[ -v substitutions ]]; then
+    eval "substitutionsList+=($substitutions)"
+fi
+
+substitute $src $target "${substitutionsList[@]}"
+
+if test -n "$isExecutable"; then
+    chmod +x $target
+fi
+
+eval "$postInstall"
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index be0057733ef2..36f785271db9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1373,8 +1373,6 @@ with pkgs;
 
   subnetcalc = callPackage ../tools/networking/subnetcalc { };
 
-  substitute = callPackage ../build-support/substitute/substitute.nix { };
-
   substituteAll = callPackage ../build-support/substitute/substitute-all.nix { };
 
   substituteAllFiles = callPackage ../build-support/substitute-files/substitute-all-files.nix { };
