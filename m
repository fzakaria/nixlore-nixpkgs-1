From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] ci/eval/compare: don't die if there aren't enough stats to compare
Date: Tue, 13 May 2025 19:10:49 +0000
Message-ID: <406825.patch.d46ae8f6a200@nixpkgs.nixlore.dev>
In-Reply-To: <406825@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825/commits/d46ae8f6a200dd6f26ece2ad4ddcbe80218ddf9f
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this when comparing two `quickTest` evals.
---
 ci/eval/compare/cmp-stats.py | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/ci/eval/compare/cmp-stats.py b/ci/eval/compare/cmp-stats.py
index 0ef9c773163a..669f13cc96b6 100644
--- a/ci/eval/compare/cmp-stats.py
+++ b/ci/eval/compare/cmp-stats.py
@@ -122,6 +122,10 @@ def perform_pairwise_tests(before_metrics: dict, after_metrics: dict) -> pd.Data
                 "t_stat": t_stat
             })
 
+    if len(results) == 0:
+        print("⚠️  Skipping comparison: we don't have enough results to compare. (Run evals without `quickTest` set to compare stats.)")
+        exit(0)
+
     df = pd.DataFrame(results).sort_values("p_value")
     return df
 
