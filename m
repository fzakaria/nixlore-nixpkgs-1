From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] check-cherry-picks.sh maintainer script: add clarifying message regarding differences found
Date: Wed, 10 Apr 2024 21:58:29 +0000
Message-ID: <303229.patch.bee915a84c1a@nixpkgs.nixlore.dev>
In-Reply-To: <303229@nixpkgs.nixlore.dev>
References: <303229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303229/commits/bee915a84c1ae38bdf8543c1096cc1847b6b5390
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dc4f2184327d7b04edda404fa8562ba5e3e17755)
---
 maintainers/scripts/check-cherry-picks.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/maintainers/scripts/check-cherry-picks.sh b/maintainers/scripts/check-cherry-picks.sh
index 6253b97f38d2..e7ffe2bf4c73 100755
--- a/maintainers/scripts/check-cherry-picks.sh
+++ b/maintainers/scripts/check-cherry-picks.sh
@@ -60,6 +60,8 @@ while read new_commit_sha ; do
 
           $range_diff_common --color
 
+          echo "Note this should not necessarily be treated as a hard fail, but a reviewer's attention should" \
+            "be drawn to it and github actions have no way of doing that but to raise a 'failure'"
           problem=1
         else
           echo "  ✔ $original_commit_sha highly similar to $new_commit_sha"
