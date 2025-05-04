From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] workflows/labels: skip for staging-next / haskell-updates / python-updates
Date: Sun, 04 May 2025 12:40:56 +0000
Message-ID: <404107.patch.c57f9b5c1136@nixpkgs.nixlore.dev>
In-Reply-To: <404107@nixpkgs.nixlore.dev>
References: <404107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404107/commits/c57f9b5c11369fa90c66ea050b09729c55617e82
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Labelling those PRs is more annoying then useful.

(cherry picked from commit 19095200155c0164eeb1629d3ad5f2a53ad40e15)
---
 .github/labeler-protected-branches.yml | 12 ++++++++++++
 .github/workflows/labels.yml           | 11 +++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 .github/labeler-protected-branches.yml

diff --git a/.github/labeler-protected-branches.yml b/.github/labeler-protected-branches.yml
new file mode 100644
index 000000000000..9e2af0e06bde
--- /dev/null
+++ b/.github/labeler-protected-branches.yml
@@ -0,0 +1,12 @@
+# This file is used by .github/workflows/labels.yml
+# This version is only run for Pull Requests from protected branches like staging-next, haskell-updates or python-updates.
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
diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
index 0ae4ee09d5ca..4aefb306c048 100644
--- a/.github/workflows/labels.yml
+++ b/.github/workflows/labels.yml
@@ -20,12 +20,23 @@ jobs:
     if: "github.repository_owner == 'NixOS' && !contains(github.event.pull_request.title, '[skip treewide]')"
     steps:
       - uses: actions/labeler@8558fd74291d67161a8a78ce36a881fa63b766a9 # v5.0.0
+        if: "!(github.pull_request.head.repo == 'NixOS' && github.ref_protected)"
         with:
           repo-token: ${{ secrets.GITHUB_TOKEN }}
           configuration-path: .github/labeler.yml # default
           sync-labels: true
       - uses: actions/labeler@8558fd74291d67161a8a78ce36a881fa63b766a9 # v5.0.0
+        if: "!(github.pull_request.head.repo == 'NixOS' && github.ref_protected)"
         with:
           repo-token: ${{ secrets.GITHUB_TOKEN }}
           configuration-path: .github/labeler-no-sync.yml
           sync-labels: false
+      - uses: actions/labeler@8558fd74291d67161a8a78ce36a881fa63b766a9 # v5.0.0
+        # Protected branches like staging-next, haskell-updates and python-updates get special labels.
+        # This is to avoid the mass of labels there, which is mostly useless - and really annoying for
+        # the backport labels.
+        if: "github.pull_request.head.repo == 'NixOS' && github.ref_protected"
+        with:
+          repo-token: ${{ secrets.GITHUB_TOKEN }}
+          configuration-path: .github/labeler-protected-branches.yml
+          sync-labels: true
