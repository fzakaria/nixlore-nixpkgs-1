From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] ci/check-cherry-picks: improve formatting of failure reports
Date: Sun, 01 Jun 2025 07:42:31 +0000
Message-ID: <412856.patch.5b8b5708ce42@nixpkgs.nixlore.dev>
In-Reply-To: <412856@nixpkgs.nixlore.dev>
References: <412856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412856/commits/5b8b5708ce42b04bfd76f24c9cf2dce6ebbdd9fd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3dff9c34c0e182dc6402ba94c0e4ff0c04dd0500)
---
 ci/check-cherry-picks.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/ci/check-cherry-picks.sh b/ci/check-cherry-picks.sh
index 4d91502e3551..f00011915dcd 100755
--- a/ci/check-cherry-picks.sh
+++ b/ci/check-cherry-picks.sh
@@ -92,7 +92,8 @@ while read -r new_commit_sha ; do
           endgroup
           log warning "Difference between $new_commit_sha and original $original_commit_sha may warrant inspection:"
 
-          $range_diff_common --color
+          # First line contains commit SHAs, which we already printed.
+          $range_diff_common --color | tail -n +2
 
           echo "Note this should not necessarily be treated as a hard fail, but a reviewer's attention should" \
             "be drawn to it and github actions have no way of doing that but to raise a 'failure'"
