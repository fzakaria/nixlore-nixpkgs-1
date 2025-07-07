From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] workflows/labels: small refactor
Date: Mon, 07 Jul 2025 19:53:10 +0000
Message-ID: <423304.patch.e90c62d5abd0@nixpkgs.nixlore.dev>
In-Reply-To: <423304@nixpkgs.nixlore.dev>
References: <423304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423304/commits/e90c62d5abd0162421dd6ffefe8b2a45ae679b58
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To avoid having a diff when moving the file in the next commit.
---
 .github/workflows/labels.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
index c6ffd31ee1a2..b27a937098ec 100644
--- a/.github/workflows/labels.yml
+++ b/.github/workflows/labels.yml
@@ -377,7 +377,7 @@ jobs:
                   github.rest.search.issuesAndPullRequests,
                   {
                     q: [
-                      `repo:"${process.env.GITHUB_REPOSITORY}"`,
+                      `repo:"${context.repo.owner}/${context.repo.repo}"`,
                       'is:open',
                       `updated:>=${cutoff.toISOString()}`
                     ].join(' AND '),
