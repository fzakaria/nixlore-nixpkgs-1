From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] maintainers/activity: wip pr creation
Date: Mon, 09 Sep 2024 03:00:16 +0000
Message-ID: <340663.patch.bd56c4552586@nixpkgs.nixlore.dev>
In-Reply-To: <340663@nixpkgs.nixlore.dev>
References: <340663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340663/commits/bd56c4552586edf30316d093a5e5c26f91e9cf59
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../scripts/activity/retire-maintainer.gql    | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)
 create mode 100644 maintainers/scripts/activity/retire-maintainer.gql

diff --git a/maintainers/scripts/activity/retire-maintainer.gql b/maintainers/scripts/activity/retire-maintainer.gql
new file mode 100644
index 000000000000..d402f09a5097
--- /dev/null
+++ b/maintainers/scripts/activity/retire-maintainer.gql
@@ -0,0 +1,19 @@
+mutation CreatePR(
+  $repositoryId: String!
+  $title: String!,
+  $body: String!,
+  $branch: String!){
+  createPullRequest(input:{
+      repositoryId: $repositoryId,
+      baseRefName: "master",
+      headRefName: $branch,
+      title: $title,
+      body: $body
+    }) {
+    clientMutationId
+    pullRequest {
+      id
+      url
+    }
+  }
+}
