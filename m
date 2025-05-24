From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] workflows: run on merge conflicts as well
Date: Sat, 24 May 2025 10:45:01 +0000
Message-ID: <410475.patch.4b2053df2c54@nixpkgs.nixlore.dev>
In-Reply-To: <410475@nixpkgs.nixlore.dev>
References: <410475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410475/commits/4b2053df2c5451acf659769db94bded0aecc0d6c
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a PR is having conflicts with the base branch, we used to skip most
jobs depending on the target branch. With this change, we still run
those jobs, but without actually merging the PR temporarily. That means
we compare the head of the PR with the merge-base of the PR's branch and
the target branch - i.e. the point where the PR branched off.

This is not 100% accurate, but that's not important, because after
resolving the merge conflicts, those workflows will run again anyway. It
allows to give early feedback, though, instead of just skipping all the
jobs.

(cherry picked from commit c77cfb9239e1aad89f668e0599f076761d7771ad)
(cherry picked from commit 3e119410bbc0545e17e557198585640ac252f4ea)
---
 .github/workflows/get-merge-commit.yml | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/.github/workflows/get-merge-commit.yml b/.github/workflows/get-merge-commit.yml
index 2bb58c5bedb1..8085b3d4d64b 100644
--- a/.github/workflows/get-merge-commit.yml
+++ b/.github/workflows/get-merge-commit.yml
@@ -68,7 +68,18 @@ jobs:
 
                 return { mergedSha, targetSha }
               } else {
-                throw new Error("The PR has a merge conflict. Skipping the rest...")
+                console.log("The PR has a merge conflict.")
+
+                const mergedSha = prInfo.head.sha
+                const targetSha = (await github.rest.repos.compareCommitsWithBasehead({
+                  owner: context.repo.owner,
+                  repo: context.repo.repo,
+                  basehead: `${prInfo.base.sha}...${prInfo.head.sha}`
+                })).data.merge_base_commit.sha
+
+                console.log(`Checking the commits:\nmerged:${mergedSha}\ntarget:${targetSha}`)
+
+                return { mergedSha, targetSha }
               }
             }
             throw new Error("Not retrying anymore. It's likely that GitHub is having internal issues: check https://www.githubstatus.com.")
