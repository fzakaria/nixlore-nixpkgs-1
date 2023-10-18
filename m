From: =?utf-8?q?Felix_Schr=C3=B6ter?= <dev@felschr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/auto-merge{,-enable,-abort}: init
Date: Wed, 18 Oct 2023 10:37:29 +0000
Message-ID: <261800.patch.1d0de5bd685c@nixpkgs.nixlore.dev>
In-Reply-To: <261800@nixpkgs.nixlore.dev>
References: <261800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261800/commits/1d0de5bd685c2a0992f087aca5edb86015a6809c
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/auto-merge-abort.yml  | 26 +++++++++++++++
 .github/workflows/auto-merge-enable.yml | 36 +++++++++++++++++++++
 .github/workflows/auto-merge.yml        | 43 +++++++++++++++++++++++++
 3 files changed, 105 insertions(+)
 create mode 100644 .github/workflows/auto-merge-abort.yml
 create mode 100644 .github/workflows/auto-merge-enable.yml
 create mode 100644 .github/workflows/auto-merge.yml

diff --git a/.github/workflows/auto-merge-abort.yml b/.github/workflows/auto-merge-abort.yml
new file mode 100644
index 000000000000..39699e670cd2
--- /dev/null
+++ b/.github/workflows/auto-merge-abort.yml
@@ -0,0 +1,26 @@
+# This action aborts auto-merging by removing the label
+# when changes are pushed.
+
+name: "abort auto merge"
+
+on:
+  pull_request_target:
+    types: [synchronize]
+
+permissions:
+  contents: read
+
+jobs:
+  auto-merge-abort:
+    permissions:
+      contents: write
+      pull-requests: write
+    name: abort auto merge
+    if: github.repository_owner == 'NixOS' && github.event.pull_request.merged == false && contains(github.event.pull_request.labels.*.name, 'auto-merge')
+    runs-on: ubuntu-latest
+    steps:
+      - name: Remove label on new commits
+        uses: actions-ecosystem/action-remove-labels@v1
+        with:
+          github_token: ${{ secrets.GITHUB_TOKEN }}
+          labels: auto-merge
diff --git a/.github/workflows/auto-merge-enable.yml b/.github/workflows/auto-merge-enable.yml
new file mode 100644
index 000000000000..0422b2f8781a
--- /dev/null
+++ b/.github/workflows/auto-merge-enable.yml
@@ -0,0 +1,36 @@
+# This action ensures the "auto-merge" label can only by used
+# by Nixpkgs Committers.
+
+name: "enable auto merge"
+
+on:
+  pull_request_target:
+    types: [labeled]
+
+permissions:
+  contents: read
+
+jobs:
+  auto-merge:
+    permissions:
+      contents: write
+      pull-requests: write
+    name: enable auto merge
+    if: github.repository_owner == 'NixOS' && github.event.pull_request.merged == false && github.event.label.name == 'auto-merge'
+    runs-on: ubuntu-latest
+    steps:
+      - name: Check if user is committer
+        id: checkUserIsCommitter
+        uses: tspascoal/get-user-teams-membership@v3
+        with:
+          organization: NixOS
+          team: Nixpkgs Committers
+          username: ${{ github.actor }}
+          GITHUB_TOKEN: ${{ secrets.GH_READ_ORG_TOKEN }} # requires scope read:org
+
+      - name: Remove label if user isn't committer
+        uses: actions-ecosystem/action-remove-labels@v1
+        if: ${{ failure() || steps.checkUserIsCommitter.outputs.isTeamMember == 'false' }}
+        with:
+          github_token: ${{ secrets.GITHUB_TOKEN }}
+          labels: auto-merge
diff --git a/.github/workflows/auto-merge.yml b/.github/workflows/auto-merge.yml
new file mode 100644
index 000000000000..66a34a299a2c
--- /dev/null
+++ b/.github/workflows/auto-merge.yml
@@ -0,0 +1,43 @@
+# This action merges PRs that are tagged with `auto-merge`
+# once all checks have succeeded.
+
+name: "auto merge"
+
+on:
+  workflow_run:
+    types: [completed]
+
+permissions:
+  contents: read
+
+jobs:
+  auto-merge:
+    permissions:
+      contents: write
+      pull-requests: write
+    name: auto merge
+    if: github.repository_owner == 'NixOS' && github.event.workflow.pull_requests[0].merged == false && contains(github.event.workflow.pull_requests[0].labels.*.name, 'auto-merge') && github.event.workflow_run.conclusion == 'success'
+    runs-on: ubuntu-latest
+    steps:
+      - name: Make sure all checks have passed
+        uses: arup-group/action-all-checks-passed@v1
+        env:
+          GITHUB_TOKEN: ${{ secrets.GITHUB_TOKEN }}
+
+      - name: Merge pull request
+        uses: actions/github-script@v4
+        with:
+          github-token: ${{ secrets.GITHUB_TOKEN }}
+          script: |
+            await github.pulls.merge({
+              owner: context.repo.owner,
+              repo: context.repo.repo,
+              pull_number: context.payload.pull_request.number,
+            })
+
+      - name: Remove label on failure
+        uses: actions-ecosystem/action-remove-labels@v1
+        if: ${{ failure() }}
+        with:
+          github_token: ${{ secrets.GITHUB_TOKEN }}
+          labels: auto-merge
