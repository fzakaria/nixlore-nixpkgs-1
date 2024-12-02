From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/eval: Also count added packages as rebuilds
Date: Mon, 02 Dec 2024 20:59:10 +0000
Message-ID: <361215.patch.d7ba9d09cb07@nixpkgs.nixlore.dev>
In-Reply-To: <361215@nixpkgs.nixlore.dev>
References: <361215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361215/commits/d7ba9d09cb0705ac2803cc41ef9c0f603c69cd80
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is also what ofborg does

(cherry picked from commit 449314825e46de832d5852f4d182e5bc2a6fdc9a)
---
 ci/eval/compare.jq | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/ci/eval/compare.jq b/ci/eval/compare.jq
index fa335aadae96..9f3a032d1384 100644
--- a/ci/eval/compare.jq
+++ b/ci/eval/compare.jq
@@ -109,11 +109,23 @@ def diff($before; $after):
 | ($after[0] | expand_system) as $after
 | .attrdiff = diff($before; $after)
 | .rebuildsByKernel = (
-  .attrdiff.changed
-  | map({
-    key: .,
-    value: diff($before."\(.)"; $after."\(.)").changed
-  })
+  [
+    (
+      .attrdiff.changed[]
+      | {
+        key: .,
+        value: diff($before."\(.)"; $after."\(.)").changed
+      }
+    )
+    ,
+    (
+      .attrdiff.added[]
+      | {
+        key: .,
+        value: ($after."\(.)" | keys)
+      }
+    )
+  ]
   | from_entries
   | transpose
 )
