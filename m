From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! actions/get-merge-commit: checkout trusted/untrusted as worktrees
Date: Tue, 24 Jun 2025 19:41:49 +0000
Message-ID: <419666.patch.9be7a9fd1b9b@nixpkgs.nixlore.dev>
In-Reply-To: <419666@nixpkgs.nixlore.dev>
References: <419666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419666/commits/9be7a9fd1b9b476c2d5efa319f74ae4955f77b2b
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/actions/get-merge-commit/action.yml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/.github/actions/get-merge-commit/action.yml b/.github/actions/get-merge-commit/action.yml
index 0de95c8604d5..2fbf0f2264a3 100644
--- a/.github/actions/get-merge-commit/action.yml
+++ b/.github/actions/get-merge-commit/action.yml
@@ -84,9 +84,11 @@ runs:
       run: |
         git fetch --depth 1 origin ${{ inputs.mergedSha || steps.commits.outputs.mergedSha }}
         git worktree add untrusted ${{ inputs.mergedSha || steps.commits.outputs.mergedSha }}
+        git -C untrusted sparse-checkout disable
 
     - if: inputs.target-as-trusted && (inputs.targetSha || steps.commits.outputs.targetSha)
       shell: bash
       run: |
         git fetch --depth 1 origin ${{ inputs.targetSha || steps.commits.outputs.targetSha }}
         git worktree add trusted ${{ inputs.targetSha || steps.commits.outputs.targetSha }}
+        git -C trusted sparse-checkout disable
