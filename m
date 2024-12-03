From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "workflows/eval: Add the eval summary as a comment"
Date: Tue, 03 Dec 2024 09:03:20 +0000
Message-ID: <361388.patch.ae52e560c05a@nixpkgs.nixlore.dev>
In-Reply-To: <361388@nixpkgs.nixlore.dev>
References: <361388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361388/commits/ae52e560c05a7715b4d2f36cf120ba0416dfa805
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 38003ce53b4815bb1bc0250c3fd8de0da741faf9.
---
 .github/workflows/eval.yml | 18 ------------------
 1 file changed, 18 deletions(-)

diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index 5c17cb86746e..f291e288c434 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -285,21 +285,3 @@ jobs:
           GH_TOKEN: ${{ github.token }}
           REPOSITORY: ${{ github.repository }}
           NUMBER: ${{ github.event.number }}
-
-      - name: Adding comments
-        if: ${{ github.event_name == 'pull_request_target' }}
-        run: |
-          # Add the eval summary as a comment
-          body="$(jq -r '
-          "## [Eval summary](https://github.com/" + env.GH_REPO + "/actions/runs/" + env.GITHUB_RUN_ID + "?pr=" + env.NUMBER + ")\n\n" +
-          "- Added packages: " + (.attrdiff.added | length | tostring) + "\n" +
-          "- Removed packages: " + (.attrdiff.removed | length | tostring) + "\n" +
-          "- Changed packages: " + (.attrdiff.changed | length | tostring) + "\n" +
-          "- Rebuild Linux: " + (.rebuildCountByKernel.linux | tostring) + "\n" +
-          "- Rebuild Darwin: " + (.rebuildCountByKernel.darwin | tostring)
-          ' <comparison/changed-paths.json)"
-          gh pr comment "$NUMBER" --edit-last --body "$body" || gh pr comment "$NUMBER" --body "$body"
-        env:
-          GH_TOKEN: ${{ github.token }}
-          GH_REPO: ${{ github.repository }}
-          NUMBER: ${{ github.event.number }}
