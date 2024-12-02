From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/eval: Add the eval summary as a comment
Date: Mon, 02 Dec 2024 11:43:27 +0000
Message-ID: <361061.patch.38003ce53b48@nixpkgs.nixlore.dev>
In-Reply-To: <361061@nixpkgs.nixlore.dev>
References: <361061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361061/commits/38003ce53b4815bb1bc0250c3fd8de0da741faf9
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/eval.yml | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index 3a061961a0cd..547b93b1bc50 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -267,3 +267,21 @@ jobs:
           GH_TOKEN: ${{ github.token }}
           REPOSITORY: ${{ github.repository }}
           NUMBER: ${{ github.event.number }}
+
+      - name: Adding comments
+        if: ${{ github.event_name == 'pull_request_target' }}
+        run: |
+          # Add the eval summary as a comment
+          body="$(jq -r '
+          "## [Eval summary](https://github.com/" + env.GH_REPO + "/actions/runs/" + env.GITHUB_RUN_ID + "?pr=" + env.NUMBER + ")\n\n" +
+          "- Added packages: " + (.attrdiff.added | length | tostring) + "\n" +
+          "- Removed packages: " + (.attrdiff.removed | length | tostring) + "\n" +
+          "- Changed packages: " + (.attrdiff.changed | length | tostring) + "\n" +
+          "- Rebuild Linux: " + (.rebuildCountByKernel.linux | tostring) + "\n" +
+          "- Rebuild Darwin: " + (.rebuildCountByKernel.darwin | tostring)
+          ' <comparison/changed-paths.json)"
+          gh pr comment "$NUMBER" --edit-last --body "$body" || gh pr comment "$NUMBER" --body "$body"
+        env:
+          GH_TOKEN: ${{ github.token }}
+          GH_REPO: ${{ github.repository }}
+          NUMBER: ${{ github.event.number }}
