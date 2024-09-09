From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] maintainers/activity: error handling and repl instructions
Date: Mon, 09 Sep 2024 03:00:09 +0000
Message-ID: <340663.patch.0d55c3d1b02c@nixpkgs.nixlore.dev>
In-Reply-To: <340663@nixpkgs.nixlore.dev>
References: <340663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340663/commits/0d55c3d1b02cce34227b0d5ab44c0afb89d001a5
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/activity/activity.bb | 36 +++++++++++++++++++-----
 1 file changed, 29 insertions(+), 7 deletions(-)

diff --git a/maintainers/scripts/activity/activity.bb b/maintainers/scripts/activity/activity.bb
index a964be4e5901..0fdf3c4e01bc 100755
--- a/maintainers/scripts/activity/activity.bb
+++ b/maintainers/scripts/activity/activity.bb
@@ -1,23 +1,45 @@
 #!/usr/bin/env bb
 
+;; to get a repl
+;; - Terminal
+;;       $ nix-shell -p babashka curl --run "bb"
+;;       user=> (load-file "activity.bb")
+;;       user=> (pprint (file-query :org-repos {:org "nixos"}))
+;; - IDE support
+;;       $ nix-shell -p babashka curl --run "bb nrepl-server"
+;;   - connect to 127.0.0.1:1667 with emacs/cider or vscode/calva
+
 (require '[babashka.curl :as curl]
          '[babashka.cli :as cli])
 
 (def graphql-path
+  "Make working directory overridable"
   (str
    (or (System/getenv "NIXOS_ACTIVITY_GQL_PATH")
        (fs/cwd))))
 
 ;; (println "graphql path:" graphql-path)
 
-(defn get-access-token []
+(defn get-access-token
+  "GitHub access token lookup"
+  []
   (or (System/getenv "ACCESS_TOKEN")
-      (slurp (fs/file (fs/home) ".config/nix/extra-token"))
-      (->> (line-seq (io/reader (fs/file (fs/home) ".config/nix/nix.conf")))
-           (map #(re-matches #"access-tokens\W*=.*github.com=(\w*)" %))
-           (map second)
-           (filter some?)
-           first)))
+      (try
+        (slurp (fs/file (fs/home) ".config/nix/gh-access-token"))
+        (catch Exception e nil))
+      (try
+        (->> (line-seq (io/reader (fs/file (fs/home) ".config/nix/nix.conf")))
+             (map #(re-matches #"access-tokens\W*=.*github.com=(\w*)" %))
+             (map second)
+             (filter some?)
+             first)
+        (catch Exception e nil))
+      (do (.println System/err "Please set GitHub Access Token
+  - ACCESS_TOKEN=<token>
+  - ~/.config/nix/gh-access-token <token>
+  - ~/.config/nix/nix.conf access-tokens = github.com=<token>
+")
+          (System/exit 1))))
 
 
 (defn query [q & [v]]
