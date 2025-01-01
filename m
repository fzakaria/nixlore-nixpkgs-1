From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] workflows/eval: Improve debuggabilitiy
Date: Wed, 01 Jan 2025 09:50:01 +0000
Message-ID: <369914.patch.300a4854ca70@nixpkgs.nixlore.dev>
In-Reply-To: <369914@nixpkgs.nixlore.dev>
References: <369914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369914/commits/300a4854ca70bc2ca346ea3d82495a80dca1b973
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sometimes successful workflows trigger that condition,
see https://github.com/NixOS/nixpkgs/actions/runs/12278493443/job/34260660227:

    Comparing against "https://github.com/NixOS/nixpkgs/actions/runs/12278495895"
    Workflow not done, waiting 10 seconds before checking again
    Workflow was not successful, cannot make comparison

Even though

    $ gh api /repos/NixOS/nixpkgs/actions/runs/12278495895 --jq .conclusion
    success

Let's print the conclusion when it's not "success" to debug this.

(cherry picked from commit aae821d4fe992fd29ff30a8c8f6589a90e1d272e)
---
 .github/workflows/eval.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index 0e857e185e37..bac9394500ac 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -172,7 +172,7 @@ jobs:
           done
 
           if [[ "$conclusion" != "success" ]]; then
-            echo "Workflow was not successful, cannot make comparison"
+            echo "Workflow was not successful (conclusion: $conclusion), cannot make comparison"
             exit 0
           fi
 
