From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] maintainers/activity: batched issue comment queries
Date: Mon, 09 Sep 2024 03:00:10 +0000
Message-ID: <340663.patch.10991e67a396@nixpkgs.nixlore.dev>
In-Reply-To: <340663@nixpkgs.nixlore.dev>
References: <340663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340663/commits/10991e67a3968ecb6ae678fcf8588250e972a1d8
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/activity/activity.bb      | 82 +++++++++++++++++--
 .../scripts/activity/issue-comments.gql       | 45 +++++-----
 2 files changed, 102 insertions(+), 25 deletions(-)

diff --git a/maintainers/scripts/activity/activity.bb b/maintainers/scripts/activity/activity.bb
index 0fdf3c4e01bc..283d5bb080f0 100755
--- a/maintainers/scripts/activity/activity.bb
+++ b/maintainers/scripts/activity/activity.bb
@@ -18,6 +18,13 @@
    (or (System/getenv "NIXOS_ACTIVITY_GQL_PATH")
        (fs/cwd))))
 
+(def maintainers-path
+  "Make maintainers path overridable"
+  (str
+   (or (System/getenv "NIXOS_MAINTAINERS_PATH")
+       (fs/canonicalize
+        (fs/file (fs/cwd) "../..")))))
+
 ;; (println "graphql path:" graphql-path)
 
 (defn get-access-token
@@ -42,12 +49,14 @@
           (System/exit 1))))
 
 
-(defn query [q & [v]]
+(defn query [q & [v n]]
   (->
    (curl/post "https://api.github.com/graphql"
               {:headers {"Authorization" (str "bearer " (get-access-token))}
+               :throw false
                :body (json/encode {:query q
-                                   :variables v})})
+                                   :variables v
+                                   :operationName n})})
    (update :body json/decode keyword)))
 
 (defn unpack-search-result [{:keys [status headers body]}]
@@ -94,9 +103,11 @@
    (update :body json/decode keyword)
    (unpack-search-result)))
 
-(defn file-query [query-name & [variables]]
-  (query (slurp (fs/file graphql-path (str (name query-name) ".gql")))
-         variables))
+(defn file-query [file-name & [variables operation-name extra-query]]
+  (query (str (slurp (fs/file graphql-path (str (name file-name) ".gql")))
+              extra-query)
+         variables
+         operation-name))
 
 (defn unwrap [response path]
   (let [{:keys [status headers body err]} response
@@ -133,7 +144,7 @@
 
 (defn issue-comment-page [login after-cursor]
   (.println System/err (format "Fetching issue comments for %s after page %s" login after-cursor))
-  (unwrap (file-query :issue-comments {:login "bendlas" :after after-cursor})
+  (unwrap (file-query :issue-comments {:login "bendlas" :after after-cursor} "IssueCommentFor")
           [:user :issueComments]))
 
 (defn issue-comments [login & [after-cursor]]
@@ -171,6 +182,65 @@
   (def icb (issue-comments "bendlas"))
   (file-query :org-contributions {:login "bendlas" :orgId org-id})
 
+(comment
+  (file-query :issue-comments
+              {:pageSize 1} #_{:after nil}
+              "Main"
+              "
+query Main($after:String,$pageSize:Int!) {
+  bendlas:user(login:\"bendlas\") { ...issueCommentFields }
+  grahamc:user(login:\"grahamc\") { ...issueCommentFields }
+}
+")
+  )
+
+  )
+
+(defn gql-sanitize [user]
+  (str "_" (str/replace user #"[^a-zA-Z0-9]" "_")))
+
+(defn issue-comments-queries [users]
+  (str/join
+   (concat
+    ["query Main($after:String,$pageSize:Int!) {\n"]
+    (mapcat
+     (fn [user]
+       ["  " (gql-sanitize user) ":user(login:\"" user "\") { ...issueCommentFields }\n"])
+     users)
+    ["}"])))
+
+(comment
+  (println (issue-comments-queries ["SuperSandro2000" "bendlas" "superherointj" "thiagokokada"]))
+  (file-query :issue-comments
+              {:pageSize 1} #_{:after nil}
+              "Main"
+              (issue-comments-queries ["SuperSandro2000" "bendlas" "superherointj" "thiagokokada"]))
+  )
+
+(defn read-maintainer-list []
+  (-> (shell/sh "nix" "eval" "--impure" "--json" "--expr"
+                (str "import "
+                     (fs/file maintainers-path "maintainer-list.nix")))
+      :out json/parse-string))
+
+(defn maintainer-names [ml]
+  (mapv (fn [[k {:strs [github]}]]
+          (or github
+              (do (.println System/err (str "WARNING: User " k " has no associated github user"))
+                  k)))
+        ml))
+
+(comment
+  (def x
+    (->
+     (file-query :issue-comments
+                 {:pageSize 6} #_{:after nil}
+                 "Main"
+                 (issue-comments-queries
+                  (take 40
+                        (maintainer-names
+                         (read-maintainer-list)))))
+     (unwrap [])))
   )
 
 ;;; CLI
diff --git a/maintainers/scripts/activity/issue-comments.gql b/maintainers/scripts/activity/issue-comments.gql
index f59dbf9e701e..fdc800f68480 100644
--- a/maintainers/scripts/activity/issue-comments.gql
+++ b/maintainers/scripts/activity/issue-comments.gql
@@ -1,25 +1,32 @@
-query($login:String!, $after:String) {
+query IssueCommentsFor($login:String!, $after:String, $pageSize:Int!) {
   user(login:$login) {
-    issueComments(
-      first: 100, after: $after, orderBy: {
-        field: UPDATED_AT,
-        direction: DESC
-      }){
-      totalCount
-      pageInfo {
-        hasNextPage
-        endCursor
-      }
-      nodes {
+    ...issueCommentFields
+  }
+}
+
+fragment issueCommentFields on User {
+  issueComments(
+    first: $pageSize, after: $after, orderBy: {
+      field: UPDATED_AT,
+      direction: DESC
+    }){
+    totalCount
+    pageInfo {
+      hasNextPage
+      endCursor
+    }
+    nodes {
+      id
+      updatedAt
+      url
+      repository {
         id
-        updatedAt
-        url
-        repository {
-          id
-          # name
-          # owner { login }
-        }
+        # name
+        # owner { login }
       }
     }
   }
 }
+
+## this file is used as a prelude to construct named queries, to fetch
+## many users at once
