From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] actions/get-merge-commit: checkout trusted/untrusted as worktrees
Date: Tue, 24 Jun 2025 19:41:48 +0000
Message-ID: <419666.patch.bf1f2db646e1@nixpkgs.nixlore.dev>
In-Reply-To: <419666@nixpkgs.nixlore.dev>
References: <419666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419666/commits/bf1f2db646e1021e062800649c242ee1e2ac084a
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be minimally more efficient, but ultimately it's just the
"right" thing to do - why keep multiple .git repos around?

Possible after Nix was updated and includes a fix around worktrees in
shallow clones.
---
 .github/actions/get-merge-commit/action.yml | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/.github/actions/get-merge-commit/action.yml b/.github/actions/get-merge-commit/action.yml
index aec17bf76858..0de95c8604d5 100644
--- a/.github/actions/get-merge-commit/action.yml
+++ b/.github/actions/get-merge-commit/action.yml
@@ -80,16 +80,13 @@ runs:
           throw new Error("Not retrying anymore. It's likely that GitHub is having internal issues: check https://www.githubstatus.com.")
 
     - if: inputs.merged-as-untrusted && (inputs.mergedSha || steps.commits.outputs.mergedSha)
-      # Would be great to do the checkouts in git worktrees of the existing spare checkout instead,
-      # but Nix is broken with them:
-      # https://github.com/NixOS/nix/issues/6073
-      uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
-      with:
-        ref: ${{ inputs.mergedSha || steps.commits.outputs.mergedSha }}
-        path: untrusted
+      shell: bash
+      run: |
+        git fetch --depth 1 origin ${{ inputs.mergedSha || steps.commits.outputs.mergedSha }}
+        git worktree add untrusted ${{ inputs.mergedSha || steps.commits.outputs.mergedSha }}
 
     - if: inputs.target-as-trusted && (inputs.targetSha || steps.commits.outputs.targetSha)
-      uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
-      with:
-        ref: ${{ inputs.targetSha || steps.commits.outputs.targetSha }}
-        path: trusted
+      shell: bash
+      run: |
+        git fetch --depth 1 origin ${{ inputs.targetSha || steps.commits.outputs.targetSha }}
+        git worktree add trusted ${{ inputs.targetSha || steps.commits.outputs.targetSha }}
