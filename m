From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] workflows/labels: manage "first-time contribution" label
Date: Sun, 22 Jun 2025 16:37:40 +0000
Message-ID: <419039.patch.29cc462120bb@nixpkgs.nixlore.dev>
In-Reply-To: <419039@nixpkgs.nixlore.dev>
References: <419039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419039/commits/29cc462120bbff57709bdae673ae3d6b847cd1dd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is currently managed with yet another bot, but we don't need to -
this fits into our workflow nicely.

(cherry picked from commit 28f3b924036d479035656bc5b1b962eb63a5e68b)
---
 .github/workflows/labels.yml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
index 870e3d98305d..177021ff1497 100644
--- a/.github/workflows/labels.yml
+++ b/.github/workflows/labels.yml
@@ -234,6 +234,8 @@ jobs:
                       '12.approvals: 2': approvals.size == 2,
                       '12.approvals: 3+': approvals.size >= 3,
                       '12.approved-by: package-maintainer': Array.from(maintainers).some(m => approvals.has(m)),
+                      '12.first-time contribution':
+                        [ 'NONE', 'FIRST_TIMER', 'FIRST_TIME_CONTRIBUTOR' ].includes(pull_request.author_association),
                     }
                   )
 
