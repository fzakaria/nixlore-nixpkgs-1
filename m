From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] lib/tests: move `packages-from-directory/*` into a subdir
Date: Thu, 28 Nov 2024 21:56:07 +0000
Message-ID: <359984.patch.3eb6c8c06526@nixpkgs.nixlore.dev>
In-Reply-To: <359984@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984/commits/3eb6c8c0652671c070addc40fd7b272e42012e11
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in preparation for adding more tests for `lib.packagesFromDirectoryRecursive`
---
 lib/tests/misc.nix                                            | 4 ++--
 lib/tests/packages-from-directory/a.nix                       | 1 -
 lib/tests/packages-from-directory/b.nix                       | 1 -
 lib/tests/packages-from-directory/c/my-extra-feature.patch    | 0
 .../c/not-a-namespace/not-a-package.nix                       | 1 -
 lib/tests/packages-from-directory/c/package.nix               | 1 -
 lib/tests/packages-from-directory/c/support-definitions.nix   | 1 -
 lib/tests/packages-from-directory/my-namespace/d.nix          | 1 -
 lib/tests/packages-from-directory/my-namespace/e.nix          | 1 -
 lib/tests/packages-from-directory/my-namespace/f/package.nix  | 1 -
 .../my-namespace/my-sub-namespace/g.nix                       | 1 -
 .../my-namespace/my-sub-namespace/h.nix                       | 1 -
 lib/tests/packages-from-directory/plain/a.nix                 | 1 +
 lib/tests/packages-from-directory/plain/b.nix                 | 1 +
 .../packages-from-directory/plain/c/my-extra-feature.patch    | 0
 .../plain/c/not-a-namespace/not-a-package.nix                 | 1 +
 lib/tests/packages-from-directory/plain/c/package.nix         | 1 +
 .../packages-from-directory/plain/c/support-definitions.nix   | 1 +
 lib/tests/packages-from-directory/plain/my-namespace/d.nix    | 1 +
 lib/tests/packages-from-directory/plain/my-namespace/e.nix    | 1 +
 .../packages-from-directory/plain/my-namespace/f/package.nix  | 1 +
 .../plain/my-namespace/my-sub-namespace/g.nix                 | 1 +
 .../plain/my-namespace/my-sub-namespace/h.nix                 | 1 +
 23 files changed, 12 insertions(+), 12 deletions(-)
 delete mode 100644 lib/tests/packages-from-directory/a.nix
 delete mode 100644 lib/tests/packages-from-directory/b.nix
 delete mode 100644 lib/tests/packages-from-directory/c/my-extra-feature.patch
 delete mode 100644 lib/tests/packages-from-directory/c/not-a-namespace/not-a-package.nix
 delete mode 100644 lib/tests/packages-from-directory/c/package.nix
 delete mode 100644 lib/tests/packages-from-directory/c/support-definitions.nix
 delete mode 100644 lib/tests/packages-from-directory/my-namespace/d.nix
 delete mode 100644 lib/tests/packages-from-directory/my-namespace/e.nix
 delete mode 100644 lib/tests/packages-from-directory/my-namespace/f/package.nix
 delete mode 100644 lib/tests/packages-from-directory/my-namespace/my-sub-namespace/g.nix
 delete mode 100644 lib/tests/packages-from-directory/my-namespace/my-sub-namespace/h.nix
 create mode 100644 lib/tests/packages-from-directory/plain/a.nix
 create mode 100644 lib/tests/packages-from-directory/plain/b.nix
 create mode 100644 lib/tests/packages-from-directory/plain/c/my-extra-feature.patch
 create mode 100644 lib/tests/packages-from-directory/plain/c/not-a-namespace/not-a-package.nix
 create mode 100644 lib/tests/packages-from-directory/plain/c/package.nix
 create mode 100644 lib/tests/packages-from-directory/plain/c/support-definitions.nix
 create mode 100644 lib/tests/packages-from-directory/plain/my-namespace/d.nix
 create mode 100644 lib/tests/packages-from-directory/plain/my-namespace/e.nix
 create mode 100644 lib/tests/packages-from-directory/plain/my-namespace/f/package.nix
 create mode 100644 lib/tests/packages-from-directory/plain/my-namespace/my-sub-namespace/g.nix
 create mode 100644 lib/tests/packages-from-directory/plain/my-namespace/my-sub-namespace/h.nix

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index f0c4b6f2c5e1..89f2d6152db1 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -2559,7 +2559,7 @@ runTests {
   testPackagesFromDirectoryRecursive = {
     expr = packagesFromDirectoryRecursive {
       callPackage = path: overrides: import path overrides;
-      directory = ./packages-from-directory;
+      directory = ./packages-from-directory/plain;
     };
     expected = {
       a = "a";
@@ -2584,7 +2584,7 @@ runTests {
   testPackagesFromDirectoryRecursiveTopLevelPackageNix = {
     expr = packagesFromDirectoryRecursive {
       callPackage = path: overrides: import path overrides;
-      directory = ./packages-from-directory/c;
+      directory = ./packages-from-directory/plain/c;
     };
     expected = "c";
   };
diff --git a/lib/tests/packages-from-directory/a.nix b/lib/tests/packages-from-directory/a.nix
deleted file mode 100644
index 0ba3be1fa5a5..000000000000
--- a/lib/tests/packages-from-directory/a.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ }: "a"
diff --git a/lib/tests/packages-from-directory/b.nix b/lib/tests/packages-from-directory/b.nix
deleted file mode 100644
index 37d4cc1dffcf..000000000000
--- a/lib/tests/packages-from-directory/b.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ }: "b"
diff --git a/lib/tests/packages-from-directory/c/my-extra-feature.patch b/lib/tests/packages-from-directory/c/my-extra-feature.patch
deleted file mode 100644
index e69de29bb2d1..000000000000
diff --git a/lib/tests/packages-from-directory/c/not-a-namespace/not-a-package.nix b/lib/tests/packages-from-directory/c/not-a-namespace/not-a-package.nix
deleted file mode 100644
index ffcd4415b08f..000000000000
--- a/lib/tests/packages-from-directory/c/not-a-namespace/not-a-package.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ }
diff --git a/lib/tests/packages-from-directory/c/package.nix b/lib/tests/packages-from-directory/c/package.nix
deleted file mode 100644
index 33caddbec880..000000000000
--- a/lib/tests/packages-from-directory/c/package.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ }: "c"
diff --git a/lib/tests/packages-from-directory/c/support-definitions.nix b/lib/tests/packages-from-directory/c/support-definitions.nix
deleted file mode 100644
index ffcd4415b08f..000000000000
--- a/lib/tests/packages-from-directory/c/support-definitions.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ }
diff --git a/lib/tests/packages-from-directory/my-namespace/d.nix b/lib/tests/packages-from-directory/my-namespace/d.nix
deleted file mode 100644
index 20596bd6a97c..000000000000
--- a/lib/tests/packages-from-directory/my-namespace/d.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ }: "d"
diff --git a/lib/tests/packages-from-directory/my-namespace/e.nix b/lib/tests/packages-from-directory/my-namespace/e.nix
deleted file mode 100644
index 9e7f6951f521..000000000000
--- a/lib/tests/packages-from-directory/my-namespace/e.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ }: "e"
diff --git a/lib/tests/packages-from-directory/my-namespace/f/package.nix b/lib/tests/packages-from-directory/my-namespace/f/package.nix
deleted file mode 100644
index d58cfe01d606..000000000000
--- a/lib/tests/packages-from-directory/my-namespace/f/package.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ }: "f"
diff --git a/lib/tests/packages-from-directory/my-namespace/my-sub-namespace/g.nix b/lib/tests/packages-from-directory/my-namespace/my-sub-namespace/g.nix
deleted file mode 100644
index e8f6b37f3468..000000000000
--- a/lib/tests/packages-from-directory/my-namespace/my-sub-namespace/g.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ }: "g"
diff --git a/lib/tests/packages-from-directory/my-namespace/my-sub-namespace/h.nix b/lib/tests/packages-from-directory/my-namespace/my-sub-namespace/h.nix
deleted file mode 100644
index 34a0416e9577..000000000000
--- a/lib/tests/packages-from-directory/my-namespace/my-sub-namespace/h.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ }: "h"
diff --git a/lib/tests/packages-from-directory/plain/a.nix b/lib/tests/packages-from-directory/plain/a.nix
new file mode 100644
index 000000000000..0ba3be1fa5a5
--- /dev/null
+++ b/lib/tests/packages-from-directory/plain/a.nix
@@ -0,0 +1 @@
+{ }: "a"
diff --git a/lib/tests/packages-from-directory/plain/b.nix b/lib/tests/packages-from-directory/plain/b.nix
new file mode 100644
index 000000000000..37d4cc1dffcf
--- /dev/null
+++ b/lib/tests/packages-from-directory/plain/b.nix
@@ -0,0 +1 @@
+{ }: "b"
diff --git a/lib/tests/packages-from-directory/plain/c/my-extra-feature.patch b/lib/tests/packages-from-directory/plain/c/my-extra-feature.patch
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/lib/tests/packages-from-directory/plain/c/not-a-namespace/not-a-package.nix b/lib/tests/packages-from-directory/plain/c/not-a-namespace/not-a-package.nix
new file mode 100644
index 000000000000..ffcd4415b08f
--- /dev/null
+++ b/lib/tests/packages-from-directory/plain/c/not-a-namespace/not-a-package.nix
@@ -0,0 +1 @@
+{ }
diff --git a/lib/tests/packages-from-directory/plain/c/package.nix b/lib/tests/packages-from-directory/plain/c/package.nix
new file mode 100644
index 000000000000..33caddbec880
--- /dev/null
+++ b/lib/tests/packages-from-directory/plain/c/package.nix
@@ -0,0 +1 @@
+{ }: "c"
diff --git a/lib/tests/packages-from-directory/plain/c/support-definitions.nix b/lib/tests/packages-from-directory/plain/c/support-definitions.nix
new file mode 100644
index 000000000000..ffcd4415b08f
--- /dev/null
+++ b/lib/tests/packages-from-directory/plain/c/support-definitions.nix
@@ -0,0 +1 @@
+{ }
diff --git a/lib/tests/packages-from-directory/plain/my-namespace/d.nix b/lib/tests/packages-from-directory/plain/my-namespace/d.nix
new file mode 100644
index 000000000000..20596bd6a97c
--- /dev/null
+++ b/lib/tests/packages-from-directory/plain/my-namespace/d.nix
@@ -0,0 +1 @@
+{ }: "d"
diff --git a/lib/tests/packages-from-directory/plain/my-namespace/e.nix b/lib/tests/packages-from-directory/plain/my-namespace/e.nix
new file mode 100644
index 000000000000..9e7f6951f521
--- /dev/null
+++ b/lib/tests/packages-from-directory/plain/my-namespace/e.nix
@@ -0,0 +1 @@
+{ }: "e"
diff --git a/lib/tests/packages-from-directory/plain/my-namespace/f/package.nix b/lib/tests/packages-from-directory/plain/my-namespace/f/package.nix
new file mode 100644
index 000000000000..d58cfe01d606
--- /dev/null
+++ b/lib/tests/packages-from-directory/plain/my-namespace/f/package.nix
@@ -0,0 +1 @@
+{ }: "f"
diff --git a/lib/tests/packages-from-directory/plain/my-namespace/my-sub-namespace/g.nix b/lib/tests/packages-from-directory/plain/my-namespace/my-sub-namespace/g.nix
new file mode 100644
index 000000000000..e8f6b37f3468
--- /dev/null
+++ b/lib/tests/packages-from-directory/plain/my-namespace/my-sub-namespace/g.nix
@@ -0,0 +1 @@
+{ }: "g"
diff --git a/lib/tests/packages-from-directory/plain/my-namespace/my-sub-namespace/h.nix b/lib/tests/packages-from-directory/plain/my-namespace/my-sub-namespace/h.nix
new file mode 100644
index 000000000000..34a0416e9577
--- /dev/null
+++ b/lib/tests/packages-from-directory/plain/my-namespace/my-sub-namespace/h.nix
@@ -0,0 +1 @@
+{ }: "h"
