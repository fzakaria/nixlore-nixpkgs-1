From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ci/eval-stats: sort output table by metric name
Date: Tue, 06 May 2025 20:36:05 +0000
Message-ID: <404744.patch.8d93fc1e47a8@nixpkgs.nixlore.dev>
In-Reply-To: <404744@nixpkgs.nixlore.dev>
References: <404744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404744/commits/8d93fc1e47a8a1424e5fceda88fc1b7a242d5010
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/eval/compare/cmp-stats.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/ci/eval/compare/cmp-stats.py b/ci/eval/compare/cmp-stats.py
index e3dc8bbd8e64..0ef9c773163a 100644
--- a/ci/eval/compare/cmp-stats.py
+++ b/ci/eval/compare/cmp-stats.py
@@ -60,6 +60,7 @@ def load_all_metrics(directory: Path) -> dict:
     return metrics
 
 def dataframe_to_markdown(df: pd.DataFrame) -> str:
+    df = df.sort_values(by=df.columns[0], ascending=True)
     markdown_lines = []
 
     # Header (get column names and format them)
