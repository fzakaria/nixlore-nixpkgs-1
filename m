From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] workflows/labels: add a `sync-labels: false` step, migrate some rules
Date: Sun, 04 May 2025 12:40:55 +0000
Message-ID: <404107.patch.84c7cffd0876@nixpkgs.nixlore.dev>
In-Reply-To: <404107@nixpkgs.nixlore.dev>
References: <404107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404107/commits/84c7cffd087608eb9b2270ba58595582a5bf8055
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8ed4f7b5a62b2e41606eb66b4c5f6d142f46370b)
---
 .github/labeler-no-sync.yml  | 21 +++++++++++++++++++++
 .github/labeler.yml          | 22 +++-------------------
 .github/workflows/labels.yml |  6 ++++++
 3 files changed, 30 insertions(+), 19 deletions(-)
 create mode 100644 .github/labeler-no-sync.yml

diff --git a/.github/labeler-no-sync.yml b/.github/labeler-no-sync.yml
new file mode 100644
index 000000000000..12080d64b134
--- /dev/null
+++ b/.github/labeler-no-sync.yml
@@ -0,0 +1,21 @@
+# This file is used by .github/workflows/labels.yml
+# This version uses `sync-labels: false`, meaning that a non-match will NOT remove the label
+
+"6.topic: policy discussion":
+  - any:
+    - changed-files:
+      - any-glob-to-any-file:
+        - .github/**/*
+        - CONTRIBUTING.md
+        - pkgs/README.md
+        - nixos/README.md
+        - maintainers/README.md
+        - lib/README.md
+        - doc/README.md
+
+"8.has: documentation":
+  - any:
+    - changed-files:
+      - any-glob-to-any-file:
+        - doc/**/*
+        - nixos/doc/**/*
diff --git a/.github/labeler.yml b/.github/labeler.yml
index 9b4ae79ce188..3c8399fde8de 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -1,3 +1,6 @@
+# This file is used by .github/workflows/labels.yml
+# This version uses `sync-labels: true`, meaning that a non-match will remove the label
+
 # NOTE: bsd, darwin and cross-compilation labels are handled by ofborg
 "6.topic: agda":
   - any:
@@ -365,18 +368,6 @@
         - pkgs/test/php/default.nix
         - pkgs/top-level/php-packages.nix
 
-"6.topic: policy discussion":
-  - any:
-    - changed-files:
-      - any-glob-to-any-file:
-        - .github/**/*
-        - CONTRIBUTING.md
-        - pkgs/README.md
-        - nixos/README.md
-        - maintainers/README.md
-        - lib/README.md
-        - doc/README.md
-
 "6.topic: printing":
   - any:
     - changed-files:
@@ -549,13 +540,6 @@
       - any-glob-to-any-file:
         - nixos/doc/manual/release-notes/**/*
 
-"8.has: documentation":
-  - any:
-    - changed-files:
-      - any-glob-to-any-file:
-        - doc/**/*
-        - nixos/doc/**/*
-
 "8.has: module (update)":
   - any:
     - changed-files:
diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
index 80a186bbfa62..0ae4ee09d5ca 100644
--- a/.github/workflows/labels.yml
+++ b/.github/workflows/labels.yml
@@ -22,4 +22,10 @@ jobs:
       - uses: actions/labeler@8558fd74291d67161a8a78ce36a881fa63b766a9 # v5.0.0
         with:
           repo-token: ${{ secrets.GITHUB_TOKEN }}
+          configuration-path: .github/labeler.yml # default
           sync-labels: true
+      - uses: actions/labeler@8558fd74291d67161a8a78ce36a881fa63b766a9 # v5.0.0
+        with:
+          repo-token: ${{ secrets.GITHUB_TOKEN }}
+          configuration-path: .github/labeler-no-sync.yml
+          sync-labels: false
