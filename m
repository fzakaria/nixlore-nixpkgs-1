From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] workflows/eval: add header for packages in summary
Date: Sat, 31 May 2025 12:40:08 +0000
Message-ID: <412659.patch.4b31cabd6ceb@nixpkgs.nixlore.dev>
In-Reply-To: <412659@nixpkgs.nixlore.dev>
References: <412659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412659/commits/4b31cabd6cebf7d3d1ea032fa32f347371e9d59e
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the stats were added with a header, the list of packages now
appeared directly below it, without any separation.
---
 ci/eval/compare/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
index f6cf1ebe7856..8b609cc8f2c4 100644
--- a/ci/eval/compare/default.nix
+++ b/ci/eval/compare/default.nix
@@ -173,7 +173,12 @@ runCommand "compare"
       } >> $out/step-summary.md
     fi
 
-    jq -r -f ${./generate-step-summary.jq} < ${changed-paths} >> $out/step-summary.md
+    {
+      echo
+      echo "# Packages"
+      echo
+      jq -r -f ${./generate-step-summary.jq} < ${changed-paths}
+    } >> $out/step-summary.md
 
     cp "$maintainersPath" "$out/maintainers.json"
   ''
