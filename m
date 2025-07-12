From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/labels: label rebuilds immediately
Date: Sat, 12 Jul 2025 14:37:30 +0000
Message-ID: <424615.patch.a0eb10ededf1@nixpkgs.nixlore.dev>
In-Reply-To: <424615@nixpkgs.nixlore.dev>
References: <424615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424615/commits/a0eb10ededf16c7149b9007bd1ec50ad89e13c4f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes labeling in the context of the `pull_request` trigger. Of
course, this was supposed to immediately label rebuilds after eval
finishes, but we somehow lost this along the way. Rebuilds are still
labeled fairly soon, because the scheduled trigger will pick up the same
PR within 10 minutes again and then apply the rebuild labels. But of
course, immediate is better.

The reason this happened is, that we're looking at `item.pull_request`
only. This is the correct distinction between "issue items" and "pull
request items", which we both get back from the /issues endpoint. But
the payload for the `pull_request*` event doesn't contain this, so
labeling in this case was treated like an issue and skipped the whole
pull request part.

(cherry picked from commit acf5bc2417093a45a549caf7da0f3a5c9ef959aa)
---
 ci/labels/labels.cjs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/labels/labels.cjs b/ci/labels/labels.cjs
index 5527059f6e45..809dc4581bb8 100644
--- a/ci/labels/labels.cjs
+++ b/ci/labels/labels.cjs
@@ -235,7 +235,7 @@ module.exports = async function ({ github, context, core, dry }) {
 
       const itemLabels = {}
 
-      if (item.pull_request) {
+      if (item.pull_request || context.payload.pull_request) {
         stats.prs++
         Object.assign(itemLabels, await handlePullRequest(item))
       } else {
