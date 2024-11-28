From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] lib.packagesFromDirectoryRecursive: add tests for nested scopes
Date: Thu, 28 Nov 2024 21:56:09 +0000
Message-ID: <359984.patch.b0df85bb5c02@nixpkgs.nixlore.dev>
In-Reply-To: <359984@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984/commits/b0df85bb5c02cb03d75049d40538069356410a7e
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix                            | 34 +++++++++++++++++++
 lib/tests/packages-from-directory/scope/a.nix |  1 +
 lib/tests/packages-from-directory/scope/b.nix |  3 ++
 .../scope/c/my-extra-feature.patch            |  0
 .../scope/c/not-a-namespace/not-a-package.nix |  1 +
 .../scope/c/package.nix                       |  1 +
 .../scope/c/support-definitions.nix           |  1 +
 .../scope/my-namespace/d.nix                  |  5 +++
 .../scope/my-namespace/e.nix                  |  3 ++
 .../scope/my-namespace/f/package.nix          |  1 +
 .../scope/my-namespace/my-sub-namespace/g.nix |  7 ++++
 .../scope/my-namespace/my-sub-namespace/h.nix |  1 +
 12 files changed, 58 insertions(+)
 create mode 100644 lib/tests/packages-from-directory/scope/a.nix
 create mode 100644 lib/tests/packages-from-directory/scope/b.nix
 create mode 100644 lib/tests/packages-from-directory/scope/c/my-extra-feature.patch
 create mode 100644 lib/tests/packages-from-directory/scope/c/not-a-namespace/not-a-package.nix
 create mode 100644 lib/tests/packages-from-directory/scope/c/package.nix
 create mode 100644 lib/tests/packages-from-directory/scope/c/support-definitions.nix
 create mode 100644 lib/tests/packages-from-directory/scope/my-namespace/d.nix
 create mode 100644 lib/tests/packages-from-directory/scope/my-namespace/e.nix
 create mode 100644 lib/tests/packages-from-directory/scope/my-namespace/f/package.nix
 create mode 100644 lib/tests/packages-from-directory/scope/my-namespace/my-sub-namespace/g.nix
 create mode 100644 lib/tests/packages-from-directory/scope/my-namespace/my-sub-namespace/h.nix

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 89f2d6152db1..613fe1e069a5 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -2588,4 +2588,38 @@ runTests {
     };
     expected = "c";
   };
+
+  # Check that `packagesFromDirectoryRecursive` can be used to create scopes
+  # for sub-directories
+  testPackagesFromDirectoryNestedScopes = let
+    inherit (lib) makeScope recurseIntoAttrs;
+    emptyScope = makeScope lib.callPackageWith (_: {});
+  in {
+    expr = lib.filterAttrsRecursive (name: value: !lib.elem name [ "callPackage" "newScope" "overrideScope" "packages" ]) (packagesFromDirectoryRecursive {
+      inherit (emptyScope) callPackage newScope;
+      recurseIntoDirectory = f: { newScope, ... }@args:
+        recurseIntoAttrs (makeScope newScope (self:
+          f (args // {
+            inherit (self) callPackage newScope;
+          })
+        ));
+      directory = ./packages-from-directory/scope;
+    });
+    expected = lib.recurseIntoAttrs {
+      a = "a";
+      b = "b";
+      # Note: Other files/directories in `./test-data/c/` are ignored and can be
+      # used by `package.nix`.
+      c = "c";
+      my-namespace = lib.recurseIntoAttrs {
+        d = "d";
+        e = "e";
+        f = "f";
+        my-sub-namespace = lib.recurseIntoAttrs {
+          g = "g";
+          h = "h";
+        };
+      };
+    };
+  };
 }
diff --git a/lib/tests/packages-from-directory/scope/a.nix b/lib/tests/packages-from-directory/scope/a.nix
new file mode 100644
index 000000000000..0ba3be1fa5a5
--- /dev/null
+++ b/lib/tests/packages-from-directory/scope/a.nix
@@ -0,0 +1 @@
+{ }: "a"
diff --git a/lib/tests/packages-from-directory/scope/b.nix b/lib/tests/packages-from-directory/scope/b.nix
new file mode 100644
index 000000000000..4201bac5693e
--- /dev/null
+++ b/lib/tests/packages-from-directory/scope/b.nix
@@ -0,0 +1,3 @@
+{ a }:
+assert a == "a";
+"b"
diff --git a/lib/tests/packages-from-directory/scope/c/my-extra-feature.patch b/lib/tests/packages-from-directory/scope/c/my-extra-feature.patch
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/lib/tests/packages-from-directory/scope/c/not-a-namespace/not-a-package.nix b/lib/tests/packages-from-directory/scope/c/not-a-namespace/not-a-package.nix
new file mode 100644
index 000000000000..ffcd4415b08f
--- /dev/null
+++ b/lib/tests/packages-from-directory/scope/c/not-a-namespace/not-a-package.nix
@@ -0,0 +1 @@
+{ }
diff --git a/lib/tests/packages-from-directory/scope/c/package.nix b/lib/tests/packages-from-directory/scope/c/package.nix
new file mode 100644
index 000000000000..33caddbec880
--- /dev/null
+++ b/lib/tests/packages-from-directory/scope/c/package.nix
@@ -0,0 +1 @@
+{ }: "c"
diff --git a/lib/tests/packages-from-directory/scope/c/support-definitions.nix b/lib/tests/packages-from-directory/scope/c/support-definitions.nix
new file mode 100644
index 000000000000..ffcd4415b08f
--- /dev/null
+++ b/lib/tests/packages-from-directory/scope/c/support-definitions.nix
@@ -0,0 +1 @@
+{ }
diff --git a/lib/tests/packages-from-directory/scope/my-namespace/d.nix b/lib/tests/packages-from-directory/scope/my-namespace/d.nix
new file mode 100644
index 000000000000..9496d021a94c
--- /dev/null
+++ b/lib/tests/packages-from-directory/scope/my-namespace/d.nix
@@ -0,0 +1,5 @@
+{ a, e }:
+# Check we can get parameter from the parent scope(s) as well as the current one
+assert a == "a";
+assert e == "e";
+"d"
diff --git a/lib/tests/packages-from-directory/scope/my-namespace/e.nix b/lib/tests/packages-from-directory/scope/my-namespace/e.nix
new file mode 100644
index 000000000000..276b80deab40
--- /dev/null
+++ b/lib/tests/packages-from-directory/scope/my-namespace/e.nix
@@ -0,0 +1,3 @@
+{ d }:
+# Check that mutual recursion is possible
+"e"
diff --git a/lib/tests/packages-from-directory/scope/my-namespace/f/package.nix b/lib/tests/packages-from-directory/scope/my-namespace/f/package.nix
new file mode 100644
index 000000000000..d58cfe01d606
--- /dev/null
+++ b/lib/tests/packages-from-directory/scope/my-namespace/f/package.nix
@@ -0,0 +1 @@
+{ }: "f"
diff --git a/lib/tests/packages-from-directory/scope/my-namespace/my-sub-namespace/g.nix b/lib/tests/packages-from-directory/scope/my-namespace/my-sub-namespace/g.nix
new file mode 100644
index 000000000000..77a79907a151
--- /dev/null
+++ b/lib/tests/packages-from-directory/scope/my-namespace/my-sub-namespace/g.nix
@@ -0,0 +1,7 @@
+{
+  a,
+  d,
+  h,
+}:
+# Check we can get parameters from ancestral scopes (e.g. the scope's grandparent)
+"g"
diff --git a/lib/tests/packages-from-directory/scope/my-namespace/my-sub-namespace/h.nix b/lib/tests/packages-from-directory/scope/my-namespace/my-sub-namespace/h.nix
new file mode 100644
index 000000000000..34a0416e9577
--- /dev/null
+++ b/lib/tests/packages-from-directory/scope/my-namespace/my-sub-namespace/h.nix
@@ -0,0 +1 @@
+{ }: "h"
