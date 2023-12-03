From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] pkgs/test/release/release-attrpaths-superset.nix: init
Date: Sun, 03 Dec 2023 06:14:07 +0000
Message-ID: <271819.patch.4efe5ca489f2@nixpkgs.nixlore.dev>
In-Reply-To: <271819@nixpkgs.nixlore.dev>
References: <271819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271819/commits/4efe5ca489f28f7e249e8a1bcf9e62cd319c3a09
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
 .../release/release-attrpaths-superset.nix    | 74 +++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/test/release/release-attrpaths-superset.nix

diff --git a/pkgs/test/release/release-attrpaths-superset.nix b/pkgs/test/release/release-attrpaths-superset.nix
new file mode 100644
index 000000000000..a5a6cb58bf82
--- /dev/null
+++ b/pkgs/test/release/release-attrpaths-superset.nix
@@ -0,0 +1,74 @@
+#
+# This derivation verifies that calculating the list of outpaths
+# using the old slow ofborg outpaths.nix script produces exactly the
+# same results as calculating them the new fast parallel way with
+# the pkgs/top-level/release-outpaths-parallel.nix script.
+#
+# This check needs access to the shared/cached store on the CT
+# runner, so it can't be executed via the migration mechanism.  It
+# has to wait for OfBorg to merge and deploy this PR:
+#
+#  https://github.com/NixOS/ofborg/pull/660
+#
+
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
+
+  pass = assert failures == [];
+}
