From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] workflows/labels: fix processing the 100 oldest PRs
Date: Fri, 27 Jun 2025 10:10:00 +0000
Message-ID: <420489.patch.28ef24b4c236@nixpkgs.nixlore.dev>
In-Reply-To: <420489@nixpkgs.nixlore.dev>
References: <420489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420489/commits/28ef24b4c236ac5c614d36db1bb4678f2fb6894d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `page` number is 1-based, but the remainder might very well be 0.
This lead to not looking at the 100 oldest PRs, ever.

(cherry picked from commit 10c63e51170fa43f4e2ff021e8e113578f855662)
---
 .github/workflows/labels.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
index 3421ef77da5e..e1b7bd987cb2 100644
--- a/.github/workflows/labels.yml
+++ b/.github/workflows/labels.yml
@@ -390,7 +390,7 @@ jobs:
                   // so it should certainly be hit on the next iteration.
                   // TODO: Evaluate after a while, whether the above holds still true and potentially implement
                   // an overlap between runs.
-                  page: total_runs % Math.ceil(total_pulls / 100)
+                  page: (total_runs % Math.ceil(total_pulls / 100)) + 1
                 })).data
 
                 // Some items might be in both search results, so filtering out duplicates as well.
