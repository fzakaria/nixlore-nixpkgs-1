From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] formats: introduce jsonWithRuntimeSubstitution
Date: Sun, 03 Mar 2024 15:13:09 +0000
Message-ID: <293034.patch.1c8d9bf860d8@nixpkgs.nixlore.dev>
In-Reply-To: <293034@nixpkgs.nixlore.dev>
References: <293034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293034/commits/1c8d9bf860d8de3f2e9510df7594e2932e7ee227
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This format allows an elegant and robust definition of settings which
are to be read from files or systemd credentials at runtime. Previous
solutions based on envsubst or similar brittle tooling had escaping
problems and no awareness of structured data.

TODO: there are some bike sheds to be painted regarding naming and
where in `lib` the utility functions belong.

Co-Authored-By: Maximilian Bosch <maximilian@mbosch.me>
---
 lib/default.nix           |  4 +++-
 lib/trivial.nix           |  4 ++++
 pkgs/pkgs-lib/formats.nix | 45 +++++++++++++++++++++++++++++++++++++++
 3 files changed, 52 insertions(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index 668c29640f9f..3ee1765a3cb5 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -75,7 +75,9 @@ let
       info showWarnings nixpkgsVersion version isInOldestRelease
       mod compare splitByAndCompare
       functionArgs setFunctionArgs isFunction toFunction mirrorFunctionArgs
-      toHexString toBaseDigits inPureEvalMode;
+      toHexString toBaseDigits inPureEvalMode
+      stringFromRuntimeFile stringFromSystemdCredential
+    ;
     inherit (self.fixedPoints) fix fix' converge extends composeExtensions
       composeManyExtensions makeExtensible makeExtensibleWithCustomName;
     inherit (self.attrsets) attrByPath hasAttrByPath setAttrByPath
diff --git a/lib/trivial.nix b/lib/trivial.nix
index fa499cbbf028..971dae032dbd 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -546,4 +546,8 @@ in {
       assert (base >= 2);
       assert (i >= 0);
       lib.reverseList (go i);
+
+  /* For use with pkgs.formats.jsonWithRuntimeSubstitution and potentially future other related formats. */
+  stringFromRuntimeFile = path: {_runtimeSource.file = path;};
+  stringFromSystemdCredential = name: {_runtimeSource.systemdCredential = name;};
 }
diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 1b72270b43ca..737448fe18b7 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -69,6 +69,51 @@ rec {
 
   };
 
+  jsonWithRuntimeSubstitution = {}: rec {
+    inherit (json {}) type;
+
+    findSubstitutions = let
+      prefixSubstitution = attrOrIndex: {attrpath, source}: { attrpath = [attrOrIndex] ++ attrpath; inherit source; };
+    in value:
+        if null == value || lib.isBool value || lib.isInt value || lib.isFloat value || lib.isString value || lib.isPath value then []
+        else
+          if lib.isList value then
+            lib.concatLists (lib.imap0 (index: value: map (prefixSubstitution index) (findSubstitutions value)) value)
+          else if lib.isAttrs value then
+            if value._runtimeSource or null != null then
+              # We shouldn't have anything other than a runtime source if this is a runtime-sourced string.
+              assert lib.attrNames value == ["_runtimeSource"];
+                [{attrpath = []; source = value._runtimeSource;}]
+            else
+              lib.concatLists (lib.mapAttrsToList (name: value: map (prefixSubstitution name) (findSubstitutions value)) value)
+          else
+            throw "unexpected type for jsonWithRuntimeSubstitution. How did you get this past module type checking??"
+    ;
+
+    generate = filename: value: let
+      substitutions = findSubstitutions value;
+      substitutionToJq = index: { attrpath, ... }:
+        "| " + lib.concatMapStrings (attr: "." + (if lib.isString attr then builtins.toJSON attr else "[${toString attr}]")) attrpath
+        + " = $file${toString index}"
+      ;
+      jqScript = ".\n" + (lib.concatStrings (lib.imap0 substitutionToJq substitutions));
+    in pkgs.writeShellScript "generate-${filename}.sh" ''
+      set -e
+      jqArgs=(
+        ${lib.concatStrings (lib.imap0 (index: { source, ... }:
+          if source ? file then
+            "--rawfile file${toString index} ${lib.escapeShellArg source.file}\n"
+          else if source ? systemdCredential then
+            ''--rawfile file${toString index} "''${CREDENTIALS_DIRECTORY:?missing credentials directory}/"${lib.escapeShellArg source.systemdCredential}''
+          else throw "Unknown runtime source type."
+        ) substitutions)}
+        ${lib.escapeShellArg jqScript}
+      )
+      ${pkgs.jq}/bin/jq < ${(json {}).generate "${filename}-unsubstituted" value} \
+        "''${jqArgs[@]}"
+    '';
+  };
+
   yaml = {}: {
 
     generate = name: value: pkgs.callPackage ({ runCommand, remarshal }: runCommand name {
