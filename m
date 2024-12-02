From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/eval: Add the step summary as a comment
Date: Mon, 02 Dec 2024 03:30:19 +0000
Message-ID: <360962.patch.83e87bee1cdb@nixpkgs.nixlore.dev>
In-Reply-To: <360962@nixpkgs.nixlore.dev>
References: <360962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360962/commits/83e87bee1cdb1ea0f905d408552e563923e71359
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/eval.yml | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index 3a061961a0cd..4e3ff7226e27 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -267,3 +267,13 @@ jobs:
           GH_TOKEN: ${{ github.token }}
           REPOSITORY: ${{ github.repository }}
           NUMBER: ${{ github.event.number }}
+
+      - name: Adding comments
+        if: ${{ github.event_name == 'pull_request_target' }}
+        run: |
+          # Add the step summary as a comment
+          gh pr comment "$NUMBER" --body-file comparison/step-summary.md
+        env:
+          GH_TOKEN: ${{ github.token }}
+          GH_REPO: ${{ github.repository }}
+          NUMBER: ${{ github.event.number }}
