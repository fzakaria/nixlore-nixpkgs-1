From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evaluator: nixpkgs package list evaluation as a package
Date: Thu, 21 Nov 2024 16:49:17 +0000
Message-ID: <357934.patch.b2c82a46931f@nixpkgs.nixlore.dev>
In-Reply-To: <357934@nixpkgs.nixlore.dev>
References: <357934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357934/commits/b2c82a46931f1918fe64aee46a98a7d20c8eff3f
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/ev/evaluated/evaluator.nix | 40 +++++++++++++++++++++++++
 pkgs/by-name/ev/evaluated/package.nix   | 22 ++++++++++++++
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/ev/evaluated/evaluator.nix
 create mode 100644 pkgs/by-name/ev/evaluated/package.nix

diff --git a/pkgs/by-name/ev/evaluated/evaluator.nix b/pkgs/by-name/ev/evaluated/evaluator.nix
new file mode 100644
index 000000000000..8cec69605d8b
--- /dev/null
+++ b/pkgs/by-name/ev/evaluated/evaluator.nix
@@ -0,0 +1,40 @@
+let
+
+  pkgs = import <nixpkgs> { };
+  inherit (pkgs.lib)
+    concatStringsSep
+    isDerivation
+    isFunction
+    isAttrs
+    mapAttrs
+    ;
+  /**
+    Helper for package tree introspection.
+
+    It emits the position of all functions
+    and derivations using `builtins.trace`
+    so that another program can quickly calculate
+    the difference of packages between two commits.
+  */
+  traceTree =
+    let
+      traceTree' =
+        tree: path:
+        let
+          pathStr = concatStringsSep "." path;
+          evaluated = builtins.tryEval tree;
+        in
+        if isFunction tree then
+          builtins.trace ":tree: function ${pathStr} :tree:" null
+        else if !evaluated.success then
+          builtins.trace ":tree: exception ${pathStr} :tree:" null
+        else if isDerivation tree then
+          builtins.trace (builtins.unsafeDiscardStringContext ":tree: derivation ${pathStr} ${tree.drvPath} :tree:") null
+        else if isAttrs tree && (tree.recurseForDerivations or false) then
+          mapAttrs (k: v: traceTree' v (path ++ [ k ])) (pkgs.recurseIntoAttrs tree)
+        else
+          null;
+    in
+    tree: traceTree' tree [ ];
+in
+traceTree (pkgs.recurseIntoAttrs pkgs)
diff --git a/pkgs/by-name/ev/evaluated/package.nix b/pkgs/by-name/ev/evaluated/package.nix
new file mode 100644
index 000000000000..716af0951d4c
--- /dev/null
+++ b/pkgs/by-name/ev/evaluated/package.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  nix,
+  runCommand,
+  path,
+}:
+
+runCommand "evaluated"
+  {
+    nixpkgs = path;
+    meta = {
+      description = "Proof of concept of using a remote builder to evaluate the package list";
+    };
+  }
+  ''
+
+    ${lib.getExe nix} eval \
+      --store ./store \
+      --extra-experimental-features nix-command \
+      -f ${./evaluator.nix} -I nixpkgs=$nixpkgs 2>&1 | tee raw.txt
+      grep ':tree:' raw.txt | sed 's;^.*:tree: *\(.*\) *:tree:.*$;\1;' > $out
+  ''
