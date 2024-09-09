From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modifypatch: init
Date: Mon, 09 Sep 2024 18:51:23 +0000
Message-ID: <340845.patch.b1d2fca5311a@nixpkgs.nixlore.dev>
In-Reply-To: <340845@nixpkgs.nixlore.dev>
References: <340845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340845/commits/b1d2fca5311a8d2acb2a37cd19e43864a4e9e36d
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`modifypatch` enables manipulating patch files like `fetchpatch` does:
prefixes can be removed or modified from each path in the patch, files
can be filtered with include or exclude glob lists, and patches can be
reverted/inverted.

This will be a companion to `applyPatches`.

A new helper function, `modifypatchscript`, is added to share code
between the two implementations without modifying the hashes of files
built by `fetchpatch`.
---
 pkgs/build-support/fetchpatch/default.nix     | 136 +++++++-----------
 pkgs/by-name/mo/modifypatch/package.nix       |  71 +++++++++
 pkgs/by-name/mo/modifypatchscript/package.nix | 104 ++++++++++++++
 3 files changed, 223 insertions(+), 88 deletions(-)
 create mode 100644 pkgs/by-name/mo/modifypatch/package.nix
 create mode 100644 pkgs/by-name/mo/modifypatchscript/package.nix

diff --git a/pkgs/build-support/fetchpatch/default.nix b/pkgs/build-support/fetchpatch/default.nix
index 97b3661bb2d4..6cc8796f9402 100644
--- a/pkgs/build-support/fetchpatch/default.nix
+++ b/pkgs/build-support/fetchpatch/default.nix
@@ -4,92 +4,52 @@
 # often change with updating of git or cgit.
 # stripLen acts as the -p parameter when applying a patch.
 
-{ lib, fetchurl, patchutils }:
-
-{ relative ? null
-, stripLen ? 0
-, decode ? "cat" # custom command to decode patch e.g. base64 -d
-, extraPrefix ? null
-, excludes ? []
-, includes ? []
-, revert ? false
-, postFetch ? ""
-, nativeBuildInputs ? []
-, ...
+{
+  lib,
+  fetchurl,
+  patchutils,
+  modifypatchscript,
+}:
+
+{
+  relative ? null,
+  stripLen ? 0,
+  decode ? "cat", # custom command to decode patch e.g. base64 -d
+  extraPrefix ? null,
+  excludes ? [ ],
+  includes ? [ ],
+  revert ? false,
+  postFetch ? "",
+  nativeBuildInputs ? [ ],
+  ...
 }@args:
-let
-  args' = if relative != null then {
-    stripLen = 1 + lib.length (lib.splitString "/" relative) + stripLen;
-    extraPrefix = lib.optionalString (extraPrefix != null) extraPrefix;
-  } else {
-    inherit stripLen extraPrefix;
-  };
-in let
-  inherit (args') stripLen extraPrefix;
-in
-lib.throwIfNot (excludes == [] || includes == [])
-  "fetchpatch: cannot use excludes and includes simultaneously"
-fetchurl ({
-  nativeBuildInputs = [ patchutils ] ++ nativeBuildInputs;
-  postFetch = ''
-    tmpfile="$TMPDIR/patch"
-
-    if [ ! -s "$out" ]; then
-      echo "error: Fetched patch file '$out' is empty!" 1>&2
-      exit 1
-    fi
-
-    set +e
-    ${decode} < "$out" > "$tmpfile"
-    if [ $? -ne 0 ] || [ ! -s "$tmpfile" ]; then
-        echo 'Failed to decode patch with command "'${lib.escapeShellArg decode}'"' >&2
-        echo 'Fetched file was (limited to 128 bytes):' >&2
-        od -A x -t x1z -v -N 128 "$out" >&2
-        exit 1
-    fi
-    set -e
-    mv "$tmpfile" "$out"
-
-    lsdiff \
-      ${lib.optionalString (relative != null) "-p1 -i ${lib.escapeShellArg relative}/'*'"} \
-      "$out" \
-    | sort -u | sed -e 's/[*?]/\\&/g' \
-    | xargs -I{} \
-      filterdiff \
-      --include={} \
-      --strip=${toString stripLen} \
-      ${lib.optionalString (extraPrefix != null) ''
-          --addoldprefix=a/${lib.escapeShellArg extraPrefix} \
-          --addnewprefix=b/${lib.escapeShellArg extraPrefix} \
-      ''} \
-      --clean "$out" > "$tmpfile"
-
-    if [ ! -s "$tmpfile" ]; then
-      echo "error: Normalized patch '$tmpfile' is empty (while the fetched file was not)!" 1>&2
-      echo "Did you maybe fetch a HTML representation of a patch instead of a raw patch?" 1>&2
-      echo "Fetched file was:" 1>&2
-      cat "$out" 1>&2
-      exit 1
-    fi
-
-    filterdiff \
-      -p1 \
-      ${builtins.toString (builtins.map (x: "-x ${lib.escapeShellArg x}") excludes)} \
-      ${builtins.toString (builtins.map (x: "-i ${lib.escapeShellArg x}") includes)} \
-      "$tmpfile" > "$out"
-
-    if [ ! -s "$out" ]; then
-      echo "error: Filtered patch '$out' is empty (while the original patch file was not)!" 1>&2
-      echo "Check your includes and excludes." 1>&2
-      echo "Normalized patch file was:" 1>&2
-      cat "$tmpfile" 1>&2
-      exit 1
-    fi
-  '' + lib.optionalString revert ''
-    interdiff "$out" /dev/null > "$tmpfile"
-    mv "$tmpfile" "$out"
-  '' + postFetch;
-} // builtins.removeAttrs args [
-  "relative" "stripLen" "decode" "extraPrefix" "excludes" "includes" "revert"
-  "postFetch" "nativeBuildInputs"
-])
+fetchurl (
+  {
+    nativeBuildInputs = [ patchutils ] ++ nativeBuildInputs;
+    postFetch = ''
+      ${modifypatchscript {
+        inherit
+          relative
+          stripLen
+          decode
+          extraPrefix
+          excludes
+          includes
+          revert
+          ;
+      }}
+      ${postFetch}
+    '';
+  }
+  // builtins.removeAttrs args [
+    "relative"
+    "stripLen"
+    "decode"
+    "extraPrefix"
+    "excludes"
+    "includes"
+    "revert"
+    "postFetch"
+    "nativeBuildInputs"
+  ]
+)
diff --git a/pkgs/by-name/mo/modifypatch/package.nix b/pkgs/by-name/mo/modifypatch/package.nix
new file mode 100644
index 000000000000..2befd163098b
--- /dev/null
+++ b/pkgs/by-name/mo/modifypatch/package.nix
@@ -0,0 +1,71 @@
+# This normalizes a patch/diff file.
+
+{
+  stdenvNoCC,
+  lib,
+  patchutils,
+  modifypatchscript,
+}:
+
+{
+  src,
+  name ? null,
+  nativeBuildInputs ? [ ],
+  preModify ? "",
+  postModify ? "",
+  derivationArgs ? { },
+
+  relative ? null,
+  stripLen ? 0,
+  decode ? "cat", # custom command to decode patch e.g. base64 -d
+  extraPrefix ? null,
+  excludes ? [ ],
+  includes ? [ ],
+  revert ? false,
+}:
+stdenvNoCC.mkDerivation (
+  {
+    inherit src;
+    passAsFile = [ "src" ];
+
+    name = if name != null then name else builtins.baseNameOf (builtins.toString src);
+
+    enableParallelBuilding = true;
+
+    dontUnpack = true;
+    dontConfigure = true;
+    dontBuild = true;
+
+    nativeBuildInputs = [ patchutils ] ++ nativeBuildInputs;
+    installPhase = ''
+      runHook preInstall
+      ${preModify}
+
+      ${modifypatchscript {
+        inherit
+          relative
+          stripLen
+          decode
+          extraPrefix
+          excludes
+          includes
+          revert
+          ;
+      }}
+
+      ${postModify}
+      runHook postInstall
+    '';
+  }
+  // lib.optionalAttrs (!derivationArgs ? meta) {
+    pos =
+      let
+        argNames = builtins.attrNames derivationArgs;
+      in
+      if builtins.length argNames > 0 then
+        builtins.unsafeGetAttrPos (builtins.head argNames) derivationArgs
+      else
+        null;
+  }
+  // derivationArgs
+)
diff --git a/pkgs/by-name/mo/modifypatchscript/package.nix b/pkgs/by-name/mo/modifypatchscript/package.nix
new file mode 100644
index 000000000000..cd176602dead
--- /dev/null
+++ b/pkgs/by-name/mo/modifypatchscript/package.nix
@@ -0,0 +1,104 @@
+{ lib }:
+
+# Get a script which modifies a patch file (stored in `$out`) in place.
+#
+# This is used to implement `modifypatch` and `fetchpatch` using the same code
+# without changing existing `fetchpatch` hashes.
+#
+# See: https://github.com/NixOS/nixpkgs/issues/25154
+#
+# The script will expect to have several binaries provided by `patchutils` and
+# `stdenvNoCC` available in the `$PATH`, including:
+# - `od`
+# - `sort`
+# - `xargs`
+# - `lsdiff`
+# - `filterdiff`
+# - `interdiff`
+{
+  relative ? null,
+  stripLen ? 0,
+  decode ? "cat", # custom command to decode patch e.g. base64 -d
+  extraPrefix ? null,
+  excludes ? [ ],
+  includes ? [ ],
+  revert ? false,
+}:
+let
+  args' =
+    if relative != null then
+      {
+        stripLen = 1 + lib.length (lib.splitString "/" relative) + stripLen;
+        extraPrefix = lib.optionalString (extraPrefix != null) extraPrefix;
+      }
+    else
+      {
+        inherit stripLen extraPrefix;
+      };
+in
+let
+  inherit (args') stripLen extraPrefix;
+in
+lib.throwIfNot (excludes == [ ] || includes == [ ])
+  "modifypatch/fetchpatch: cannot use excludes and includes simultaneously"
+  ''
+    tmpfile="patch"
+
+    if [ ! -s "$out" ]; then
+      echo "error: Fetched patch file '$out' is empty!" 1>&2
+      exit 1
+    fi
+
+    set +e
+    ${decode} < "$out" > "$tmpfile"
+    if [ $? -ne 0 ] || [ ! -s "$tmpfile" ]; then
+        echo 'Failed to decode patch with command "'${lib.escapeShellArg decode}'"' >&2
+        echo 'Patch was (limited to 128 bytes):' >&2
+        od -A x -t x1z -v -N 128 "$out" >&2
+        exit 1
+    fi
+    set -e
+    mv "$tmpfile" "$out"
+
+    lsdiff \
+      ${lib.optionalString (relative != null) "-p1 -i ${lib.escapeShellArg relative}/'*'"} \
+      "$out" \
+    | sort -u | sed -e 's/[*?]/\\&/g' \
+    | xargs -I{} \
+      filterdiff \
+      --include={} \
+      --strip=${toString stripLen} \
+      ${
+        lib.optionalString (extraPrefix != null) ''
+          --addoldprefix=a/${lib.escapeShellArg extraPrefix} \
+          --addnewprefix=b/${lib.escapeShellArg extraPrefix} \
+        ''
+      } \
+      --clean "$out" > "$tmpfile"
+
+    if [ ! -s "$tmpfile" ]; then
+      echo "error: Normalized patch '$tmpfile' is empty (while the fetched file was not)!" 1>&2
+      echo "Did you maybe fetch a HTML representation of a patch instead of a raw patch?" 1>&2
+      echo "Fetched file was:" 1>&2
+      cat "$out" 1>&2
+      exit 1
+    fi
+
+    filterdiff \
+      -p1 \
+      ${builtins.toString (builtins.map (x: "-x ${lib.escapeShellArg x}") excludes)} \
+      ${builtins.toString (builtins.map (x: "-i ${lib.escapeShellArg x}") includes)} \
+      "$tmpfile" > "$out"
+
+    if [ ! -s "$out" ]; then
+      echo "error: Filtered patch '$out' is empty (while the original patch file was not)!" 1>&2
+      echo "Check your includes and excludes." 1>&2
+      echo "Normalized patch file was:" 1>&2
+      cat "$tmpfile" 1>&2
+      exit 1
+    fi
+  ''
++ lib.optionalString revert ''
+  interdiff "$out" /dev/null > "$tmpfile"
+  mv "$tmpfile" "$out"
+''
