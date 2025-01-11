From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] workflows/eval: fix actionlint
Date: Sat, 11 Jan 2025 14:12:06 +0000
Message-ID: <372939.patch.40d3bb9d5ec4@nixpkgs.nixlore.dev>
In-Reply-To: <372939@nixpkgs.nixlore.dev>
References: <372939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372939/commits/40d3bb9d5ec4c0a1ddd556de12fbc0367ce54694
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mergedSha is available from needs.get-merge-commit, not needs.attrs.
Actionlint rightfully complains about that.

The code still works as expected because nixpkgs/ is checked out at
mergedSha, so the diff will be between mergedSha and baseSha.

(cherry picked from commit 72fd375d1c6685cf1e6cbaf1142f86fafc33103c)
---
 .github/workflows/eval.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index 64969dc2b426..152a1b5d3468 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -203,7 +203,7 @@ jobs:
         if: steps.baseRunId.outputs.baseRunId
         run: |
           git -C nixpkgs worktree add ../base ${{ needs.attrs.outputs.baseSha }}
-          git -C nixpkgs diff --name-only ${{ needs.attrs.outputs.baseSha }} ${{ needs.attrs.outputs.mergedSha }} \
+          git -C nixpkgs diff --name-only ${{ needs.attrs.outputs.baseSha }} \
             | jq --raw-input --slurp 'split("\n")[:-1]' > touched-files.json
 
           # Use the base branch to get accurate maintainer info
