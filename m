From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] workflows/labeler: fix repo owner condition
Date: Sun, 04 May 2025 12:40:58 +0000
Message-ID: <404107.patch.d21dd87c031d@nixpkgs.nixlore.dev>
In-Reply-To: <404107@nixpkgs.nixlore.dev>
References: <404107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404107/commits/d21dd87c031d132a10f000ec9eab0dcf6c6e245b
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduced in #402332, but broken on all ends:
- pull_request needs to be event.pull_request
- pull_request.head is an object, not a string
- github.ref_protected is about the target branch, because this runs as
a pull_request_target event

Thus, we need to list the branches manually.

(cherry picked from commit e67623596d0f31f912652729993ec20f8bd91059)
---
 .github/labeler-development-branches.yml | 23 +++++++++++++++++++++
 .github/labeler-protected-branches.yml   | 23 ---------------------
 .github/workflows/labels.yml             | 26 ++++++++++++++++++++----
 3 files changed, 45 insertions(+), 27 deletions(-)
 create mode 100644 .github/labeler-development-branches.yml
 delete mode 100644 .github/labeler-protected-branches.yml

diff --git a/.github/labeler-development-branches.yml b/.github/labeler-development-branches.yml
new file mode 100644
index 000000000000..e0b855a07cde
--- /dev/null
+++ b/.github/labeler-development-branches.yml
@@ -0,0 +1,23 @@
+# This file is used by .github/workflows/labels.yml
+# This version is only run for Pull Requests from development branches like staging-next, haskell-updates or python-updates.
+
+"4.workflow: package set update":
+  - any:
+    - head-branch:
+      - '-updates$'
+
+"4.workflow: staging":
+  - any:
+    - head-branch:
+      - '^staging-next$'
+      - '^staging-next-'
+
+"6.topic: haskell":
+  - any:
+    - head-branch:
+      - '^haskell-updates$'
+
+"6.topic: python":
+  - any:
+    - head-branch:
+      - '^python-updates$'
diff --git a/.github/labeler-protected-branches.yml b/.github/labeler-protected-branches.yml
deleted file mode 100644
index b8c0af693338..000000000000
--- a/.github/labeler-protected-branches.yml
+++ /dev/null
@@ -1,23 +0,0 @@
-# This file is used by .github/workflows/labels.yml
-# This version is only run for Pull Requests from protected branches like staging-next, haskell-updates or python-updates.
-
-"4.workflow: package set update":
-  - any:
-    - head-branch:
-      - '-updates$'
-
-"4.workflow: staging":
-  - any:
-    - head-branch:
-      - '^staging-next$'
-      - '^staging-next-'
-
-"6.topic: haskell":
-  - any:
-    - head-branch:
-      - '^haskell-updates$'
-
-"6.topic: python":
-  - any:
-    - head-branch:
-      - '^python-updates$'
diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
index 4aefb306c048..2c003bf1dec4 100644
--- a/.github/workflows/labels.yml
+++ b/.github/workflows/labels.yml
@@ -20,22 +20,40 @@ jobs:
     if: "github.repository_owner == 'NixOS' && !contains(github.event.pull_request.title, '[skip treewide]')"
     steps:
       - uses: actions/labeler@8558fd74291d67161a8a78ce36a881fa63b766a9 # v5.0.0
-        if: "!(github.pull_request.head.repo == 'NixOS' && github.ref_protected)"
+        if: |
+          github.event.pull_request.head.repo.owner.login != 'NixOS' || !(
+            github.head_ref == "haskell-updates" ||
+            github.head_ref == "python-updates" ||
+            github.head_ref == "staging-next" ||
+            startsWith(github.head_ref, "staging-next-")
+          )
         with:
           repo-token: ${{ secrets.GITHUB_TOKEN }}
           configuration-path: .github/labeler.yml # default
           sync-labels: true
       - uses: actions/labeler@8558fd74291d67161a8a78ce36a881fa63b766a9 # v5.0.0
-        if: "!(github.pull_request.head.repo == 'NixOS' && github.ref_protected)"
+        if: |
+          github.event.pull_request.head.repo.owner.login != 'NixOS' || !(
+            github.head_ref == "haskell-updates" ||
+            github.head_ref == "python-updates" ||
+            github.head_ref == "staging-next" ||
+            startsWith(github.head_ref, "staging-next-")
+          )
         with:
           repo-token: ${{ secrets.GITHUB_TOKEN }}
           configuration-path: .github/labeler-no-sync.yml
           sync-labels: false
       - uses: actions/labeler@8558fd74291d67161a8a78ce36a881fa63b766a9 # v5.0.0
-        # Protected branches like staging-next, haskell-updates and python-updates get special labels.
+        # Development branches like staging-next, haskell-updates and python-updates get special labels.
         # This is to avoid the mass of labels there, which is mostly useless - and really annoying for
         # the backport labels.
-        if: "github.pull_request.head.repo == 'NixOS' && github.ref_protected"
+        if: |
+          github.event.pull_request.head.repo.owner.login == 'NixOS' && (
+            github.head_ref == "haskell-updates" ||
+            github.head_ref == "python-updates" ||
+            github.head_ref == "staging-next" ||
+            startsWith(github.head_ref, "staging-next-")
+          )
         with:
           repo-token: ${{ secrets.GITHUB_TOKEN }}
           configuration-path: .github/labeler-protected-branches.yml
