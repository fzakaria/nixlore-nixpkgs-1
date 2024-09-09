From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] maintainers/activity: gh-access-token -> maintainer-activity-access-token
Date: Mon, 09 Sep 2024 03:00:15 +0000
Message-ID: <340663.patch.538d15d99cfa@nixpkgs.nixlore.dev>
In-Reply-To: <340663@nixpkgs.nixlore.dev>
References: <340663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340663/commits/538d15d99cfa7858ac49e6009b66b8c5e69bf636
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also README
---
 maintainers/scripts/activity/README.md   | 49 ++++++++++++++++++++++++
 maintainers/scripts/activity/activity.bb |  8 ++--
 2 files changed, 53 insertions(+), 4 deletions(-)
 create mode 100644 maintainers/scripts/activity/README.md

diff --git a/maintainers/scripts/activity/README.md b/maintainers/scripts/activity/README.md
new file mode 100644
index 000000000000..1661ec2a46d3
--- /dev/null
+++ b/maintainers/scripts/activity/README.md
@@ -0,0 +1,49 @@
+# NixOS maintainer activities
+
+In order to maintain `maintainer-list.nix` itself we need a
+standardized way to interact with inactive maintainers.
+
+`./activity.bb` is a program, supporting various related tasks.
+
+## Setup
+
+### Access token
+
+- Create a personal access token https://github.com/settings/tokens with capabilities
+  - `public_repo`
+  - `read:org`
+- Save to `~/.config/nix/maintainer-activity-access-token` or as a [regular nix access token](https://nix.dev/manual/nix/2.18/command-ref/conf-file#conf-access-tokens)
+
+### Environment
+
+```sh
+nix-shell -p babashka curl jq
+```
+
+## List github user names from `maintainer-list.nix`
+
+```sh
+./activity.bb maintainer names
+```
+
+## Extract data from github
+
+```sh
+./activity.bb gh latest-issue-comment-for <user> | jq
+./activity.bb gh latest-contributions-for <user> | jq
+./activity.bb gh search-for <user> | jq
+```
+
+## Find more data to extract from github
+
+```sh
+./activity.bb gh explorer
+```
+
+## Change `./activity.bb`
+
+```sh
+bb nrepl-server
+```
+
+Instructions at start of file in `./activity.bb`.
diff --git a/maintainers/scripts/activity/activity.bb b/maintainers/scripts/activity/activity.bb
index 6aeb170be459..aa80537e8a1c 100755
--- a/maintainers/scripts/activity/activity.bb
+++ b/maintainers/scripts/activity/activity.bb
@@ -36,7 +36,7 @@
   []
   (or (System/getenv "ACCESS_TOKEN")
       (try
-        (slurp (fs/file (fs/home) ".config/nix/gh-access-token"))
+        (slurp (fs/file (fs/home) ".config/nix/maintainer-activity-access-token"))
         (catch Exception e nil))
       (try
         (->> (line-seq (io/reader (fs/file (fs/home) ".config/nix/nix.conf")))
@@ -47,7 +47,7 @@
         (catch Exception e nil))
       (do (.println System/err "Please set GitHub Access Token
   - ACCESS_TOKEN=<token>
-  - ~/.config/nix/gh-access-token <token>
+  - ~/.config/nix/maintainer-activity-access-token <token>
   - ~/.config/nix/nix.conf access-tokens = github.com=<token>
 ")
           (System/exit 1))))
@@ -237,8 +237,8 @@
   (file-query :org-contributions {:login "bendlas" :orgId org-id}))
 
 ;; Batched queries are a specialty use case, enabled by graphql named
-;; queries. Cannot be parameterized in a .gql file, so needs full
-;; query generation.
+;; queries. Cannot be parameterized in a .gql file (but still re-use
+;; fragments), so need stringual query generation.
 
 (comment
   (file-query :issue-comments
