From: "rina" <k@rina.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] compiler-explorer: attrsToDot is a Nix function now.
Date: Thu, 22 Feb 2024 20:51:13 +0000
Message-ID: <290706.patch.70adac73bada@nixpkgs.nixlore.dev>
In-Reply-To: <290706@nixpkgs.nixlore.dev>
References: <290706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290706/commits/70adac73bada58254ad7a1e22717c2487bb019b2
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

avoiding import-from-derivation.
---
 .../co/compiler-explorer/cfg/utils.nix        | 48 ++++++++-----------
 1 file changed, 21 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/co/compiler-explorer/cfg/utils.nix b/pkgs/by-name/co/compiler-explorer/cfg/utils.nix
index e2cf5261db2e..7bd8e9db559c 100644
--- a/pkgs/by-name/co/compiler-explorer/cfg/utils.nix
+++ b/pkgs/by-name/co/compiler-explorer/cfg/utils.nix
@@ -1,26 +1,17 @@
 { lib, writeText, runCommand, python3Full }:
 rec {
-  pythonJsonToDot = writeText "jstodot" ''
-    import sys
-    import json
-    def dot_notate(obj, target=None, prefix=""):
-        if target is None:
-            target = {}
-        for key, value in obj.items():
-            if isinstance(value, dict):
-                dot_notate(value, target, prefix + key + ".")
-            else:
-                target[prefix + key] = value
-        return '\n'.join([f"{key}={value}" for key, value in target.items()])
-    try:
-        print(dot_notate(json.loads(sys.stdin.read())))
-    except json.JSONDecodeError as e:
-        print(f'Error parsing JSON: {e}', file=sys.stderr)
-  '';
-
-  attrToDot = x: builtins.readFile (runCommand "jsonToDot.dot" { } ''
-    echo '${builtins.toJSON x}' | ${python3Full}/bin/python ${pythonJsonToDot} > $out
-  '');
+  attrToDot =
+    let
+      attrToDotHelper = prefix: x:
+        lib.concatStrings
+          (lib.mapAttrsToList
+            (k: v:
+              if builtins.elem (builtins.typeOf v) [ "string" "int" "float" ]
+              then "${prefix}${k}=${toString v}\n"
+              else attrToDotHelper "${prefix}${k}." v)
+            x);
+    in
+    attrToDotHelper "";
 
   compilerEntry = (compilerPkg: compilerName: compilerBinary:
     rec {
@@ -37,11 +28,14 @@ rec {
 
   ce_configuredCompilersListFromEntries = (entries: builtins.concatStringsSep ":" (map (entry: "${entry.entry}") entries));
 
-  ce_configuredCompilerNameAndBinaryListFromEntries = (prefix: entries: builtins.concatStringsSep "\n" (map
-    (entry:
-      "${prefix}.${entry.entry}.exe=${entry.compilerPath}"
-      + "\n" +
-      "${prefix}.${entry.entry}.name=${entry.visibleName}")
-    entries));
+  ce_configuredCompilerNameAndBinaryListFromEntries =
+    prefix: lib.concatMapStrings
+      (entry:
+        attrToDot {
+          ${prefix}.${entry.entry} = {
+            exe = entry.compilerPath;
+            name = entry.visibleName;
+          };
+        });
 
 }
