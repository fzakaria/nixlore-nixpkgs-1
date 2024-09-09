From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] maintainers/activity: --nixpkgs-only flag for issue-comments
Date: Mon, 09 Sep 2024 03:00:18 +0000
Message-ID: <340663.patch.008073458d78@nixpkgs.nixlore.dev>
In-Reply-To: <340663@nixpkgs.nixlore.dev>
References: <340663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340663/commits/008073458d78fe7202984cd11d83c5ab61b26733
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/activity/activity.bb | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/maintainers/scripts/activity/activity.bb b/maintainers/scripts/activity/activity.bb
index fdcd2401e106..84f1c3244ec4 100755
--- a/maintainers/scripts/activity/activity.bb
+++ b/maintainers/scripts/activity/activity.bb
@@ -65,11 +65,12 @@
                          (io/reader (io/file graphql-path
                                              "repos.edn")))))
 
-(def interesting-repo?
+(defn interesting-repo? [nixpkgs-only]
   (into #{}
         (map repo-map)
-        #_["nix" "nixpkgs"] ; to scope down which repos to look at
-        (keys repo-map)))
+        (if nixpkgs-only
+          ["nixpkgs"]           ; to scope down which repos to look at
+          (keys repo-map))))
 
 ;; # low-level access: graphql
 
@@ -213,9 +214,10 @@
 
 (defn latest-issue-comment-for
   "Find latest issue comment for user within NixOS"
-  [login]
+  [login nixpkgs-only]
   (-> (issue-comments login)
-      (->> (filter (comp interesting-repo? :id :repository)))
+      (->> (filter (comp (interesting-repo? nixpkgs-only)
+                         :id :repository)))
       first
       (dissoc :repository)))
 
@@ -368,13 +370,20 @@ query Main($after:String,$pageSize:Int!) {
   {:user {:require true
           :desc "A GitHub user to operate on"}})
 
+(def issue-comments-spec
+  {:nixpkgs-only {:require false
+                  :coerce :boolean
+                  :desc "Whether to only look at nixpkgs or all nixos repositories"}})
+
 (declare help-dispatch)
 (def table
   [{:cmds ["gh" "latest-issue-comment-for"]
-    :spec user-spec
+    :spec (merge user-spec
+                 issue-comments-spec)
     :error-fn exit-error
     :fn #(assoc % :entry latest-issue-comment-for
-                :eargs [(-> % :opts :user)] )
+                :eargs [(-> % :opts :user)
+                        (-> % :opts :nixpkgs-only)] )
     :args->opts [:user]}
    {:cmds ["gh" "latest-contributions-for"]
     :spec user-spec
