From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] pkgs/test/release/release-attrpaths-superset.nix: init
Date: Thu, 30 Nov 2023 04:13:52 +0000
Message-ID: <271101.patch.0cd4fa241313@nixpkgs.nixlore.dev>
In-Reply-To: <271101@nixpkgs.nixlore.dev>
References: <271101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271101/commits/0cd4fa241313ebf1127a0c5ed89cb0d214f2535e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test checks that what release-attrpaths-superset.nix calculates
is in fact a superset of the attributes which are calculated by the
much-slower ofborg method.

To run the test, invoke this command:

  nix-build pkgs/test/release/release-attrpaths-superset.nix -A failures

The result should be the empty list [].
---
 .../release/release-attrpaths-superset.nix    | 59 +++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/test/release/release-attrpaths-superset.nix

diff --git a/pkgs/test/release/release-attrpaths-superset.nix b/pkgs/test/release/release-attrpaths-superset.nix
new file mode 100644
index 000000000000..58a8f961d9b5
--- /dev/null
+++ b/pkgs/test/release/release-attrpaths-superset.nix
@@ -0,0 +1,59 @@
+{ lib ? import ../../../lib
+, pkgs ? import ../../.. { }
+}:
+let
+
+  nixpkgs-source = lib.cleanSource ../../..;
+
+  attrpaths-calculated-the-ofborg-way-drv =
+    pkgs.runCommand "attrpaths-calculated-the-ofborg-way.txt" {} ''
+      cp -r ${nixpkgs-source} nixpkgs
+      mkdir fake-store
+      ${pkgs.nix}/bin/nix-env --store ./fake-store \
+        -qaP \
+        --no-name \
+        --arg checkMeta false \
+        --argstr path $(pwd)/nixpkgs \
+        -f nixpkgs/pkgs/top-level/release-outpaths.nix \
+      | sed 's/\.[^.]*$//' \
+      | sort \
+      | uniq \
+      > $out
+    '';
+
+  # yes, IFD
+  attrpaths-calculated-the-ofborg-way =
+    lib.splitString "\n"
+      (builtins.readFile
+        (import attrpaths-calculated-the-ofborg-way-drv)
+      );
+
+  attrpaths-calculated-the-fast-way =
+    (import ../../../pkgs/top-level/release-attrpaths-superset.nix { })
+      .names;
+
+  attrset-with-every-ofborg-way-attr-set-to-true =
+    builtins.listToAttrs
+      (map (path: lib.nameValuePair path true)
+        attrpaths-calculated-the-ofborg-way);
+
+  attrset-with-every-fast-way-attr-set-to-false =
+    builtins.listToAttrs
+      (map (path: lib.nameValuePair path false)
+        attrpaths-calculated-the-fast-way);
+
+  attrset-should-have-no-true-attrvalues =
+    attrset-with-every-ofborg-way-attr-set-to-true
+    // attrset-with-every-fast-way-attr-set-to-false;
+
+  failures =
+    lib.filter
+      (v: v != null)
+      (lib.mapAttrsToList
+        (k: v: if v == true then k else null)
+        attrset-should-have-no-true-attrvalues);
+
+in {
+  # should be []
+  inherit failures;
+}
