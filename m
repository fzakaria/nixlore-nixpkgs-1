From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eval/tag: remove pull request author from reviewer list
Date: Thu, 02 Jan 2025 10:58:07 +0000
Message-ID: <370186.patch.a2cf902e5767@nixpkgs.nixlore.dev>
In-Reply-To: <370186@nixpkgs.nixlore.dev>
References: <370186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370186/commits/a2cf902e5767e0912429393eee7498c9d76cce0a
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/eval.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index ab62551ce468..dd0d28ee051e 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -272,7 +272,7 @@ jobs:
           # There appears to be no API to request reviews based on GitHub IDs
           jq -r 'keys[]' comparison/maintainers.json \
             | while read -r id; do gh api /user/"$id"; done \
-            | jq -s '{ reviewers: map(.login) }' \
+            | jq -s --arg author "${{ github.event.pull_request.user.login }}" '{ reviewers: map(.login) | map(select(. != $author)) }' \
             > reviewers.json
 
           # Request reviewers from maintainers of changed output paths
