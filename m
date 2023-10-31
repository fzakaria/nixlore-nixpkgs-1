From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci: automatically maintain PR approval labels via a GH action
Date: Tue, 31 Oct 2023 17:39:54 +0000
Message-ID: <264633.patch.7fe2ded06a8b@nixpkgs.nixlore.dev>
In-Reply-To: <264633@nixpkgs.nixlore.dev>
References: <264633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264633/commits/7fe2ded06a8b7d9f137e3b15000e7a2206f843b5
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaces the bot currently running as my personal account. This is the
same codebase, so there should be no major change in behavior.
---
 .github/workflows/label-approved.yml | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)
 create mode 100644 .github/workflows/label-approved.yml

diff --git a/.github/workflows/label-approved.yml b/.github/workflows/label-approved.yml
new file mode 100644
index 000000000000..0602b21fa2d2
--- /dev/null
+++ b/.github/workflows/label-approved.yml
@@ -0,0 +1,19 @@
+name: Update Pull Request Approval Labels
+on:
+  pull_request_review:
+  pull_request:
+    types: [synchronize]
+
+permissions:
+  issues: write
+  pull-requests: write
+
+jobs:
+  label-approved:
+    runs-on: ubuntu-latest
+    if: "github.repository_owner == 'NixOS'"
+    steps:
+      - uses: nix-community/label-approved@v1
+        with:
+          github_token: ${{ secrets.GITHUB_TOKEN }}
+          pr_number: ${{ github.event.pull_request.number || github.event.number }}
