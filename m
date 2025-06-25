From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] workflows/labels: fix stale label date sorting
Date: Wed, 25 Jun 2025 07:07:13 +0000
Message-ID: <419802.patch.247077768c9e@nixpkgs.nixlore.dev>
In-Reply-To: <419802@nixpkgs.nixlore.dev>
References: <419802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419802/commits/247077768c9e13bf0851d95ad27b45c89998cbce
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the help of:
https://stackabuse.com/how-to-sort-an-array-by-date-in-javascript/

(cherry picked from commit c9257371dc8bc0a2f1e2c65997d2cc4a5ad7996e)
---
 .github/workflows/labels.yml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
index 9c664d9c11f9..1aa46d751206 100644
--- a/.github/workflows/labels.yml
+++ b/.github/workflows/labels.yml
@@ -246,8 +246,8 @@ jobs:
                     'unmarked_as_duplicate',
                   ].includes(event))
                   .map(({ created_at, updated_at, committer, submitted_at }) => new Date(updated_at ?? created_at ?? submitted_at ?? committer.date))
-                  .sort()
-                  .reverse()
+                  // Reverse sort by date value. The default sort() sorts by string representation, which is bad for dates.
+                  .sort((a,b) => b-a)
                   .at(0) ?? item.created_at
                 )
 
