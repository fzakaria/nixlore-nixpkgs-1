From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/pr: don't run Reviewers/request when the PR is a draft
Date: Sun, 06 Jul 2025 13:52:01 +0000
Message-ID: <422941.patch.e60adea48ceb@nixpkgs.nixlore.dev>
In-Reply-To: <422941@nixpkgs.nixlore.dev>
References: <422941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422941/commits/e60adea48cebb53661cf5950b7fd1d0d8aa9e0a9
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't do anything when the PR is a draft, so no need to bother.
---
 .github/workflows/pr.yml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/.github/workflows/pr.yml b/.github/workflows/pr.yml
index d3a6d2a56a82..f55e1ee9cbcd 100644
--- a/.github/workflows/pr.yml
+++ b/.github/workflows/pr.yml
@@ -112,6 +112,8 @@ jobs:
     name: Reviewers
     needs: [prepare, eval]
     if: |
+      !github.event.pull_request.draft &&
+      !github.event.pull_request_target.draft &&
       needs.prepare.outputs.targetSha &&
       !contains(fromJSON(needs.prepare.outputs.headBranch).type, 'development')
     uses: ./.github/workflows/reviewers.yml
