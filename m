From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] maintainers/activity: github graphiql explorer
Date: Mon, 09 Sep 2024 03:00:13 +0000
Message-ID: <340663.patch.3d77dcb64c21@nixpkgs.nixlore.dev>
In-Reply-To: <340663@nixpkgs.nixlore.dev>
References: <340663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340663/commits/3d77dcb64c2142bd8e8e5bc1e9b91774de1569cf
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/activity/activity.bb      | 44 +++++++++++
 .../scripts/activity/explorer/index.html      | 76 +++++++++++++++++++
 2 files changed, 120 insertions(+)
 create mode 100644 maintainers/scripts/activity/explorer/index.html

diff --git a/maintainers/scripts/activity/activity.bb b/maintainers/scripts/activity/activity.bb
index 0c62c174a6a6..c6bca0596024 100755
--- a/maintainers/scripts/activity/activity.bb
+++ b/maintainers/scripts/activity/activity.bb
@@ -249,6 +249,47 @@ query Main($after:String,$pageSize:Int!) {
      (unwrap [])))
   )
 
+;;; graphql explorer
+
+;; proxying requests to https://api.github.com/graphql
+;; in order to work with CORS rules
+
+(require '[org.httpkit.server :as server]
+         '[org.httpkit.client :as client])
+(defn router
+  "HTTP routes for explorer"
+  [auth-header]
+  (fn [req]
+    (try (let [resp (case (:uri req)
+                      "/" {:headers {"Content-Type" "text/html"}
+                           :body (fs/file wd "explorer/index.html")}
+                      "/graphql" (select-keys
+                                  @(client/post "https://api.github.com/graphql"
+                                                {:headers {"Authorization" auth-header}
+                                                 :body (:body req)})
+                                  [:status :body])
+                      {:status 404})]
+           resp)
+         (catch Exception e
+           (println "Request error" e)
+           {:status 500}))))
+
+(defn serve-explorer
+  "Start server for graphiql explorer"
+  [access-token]
+  (server/run-server
+   (router (str "bearer " access-token))
+   {:port 1337
+    :legacy-return-value? false})
+  (println "Running on localhost:1337")
+  (shell/sh "xdg-open" "http://localhost:1337")
+  @(promise))
+
+(comment
+  ;; run webserver in a thread, so that repl doesn't hang
+  (def server (future (serve-explorer (get-access-token))))
+  #__)
+
 ;;; CLI - Command line interface
 
 (defn exit-error [{:keys [spec type cause msg option] :as data}]
@@ -291,6 +332,9 @@ query Main($after:String,$pageSize:Int!) {
     :fn #(assoc % :entry search-for
                 :eargs [(-> % :opts :user)])
     :args->opts [:user]}
+   {:cmds ["gh" "explorer"]
+    :error-fn exit-error
+    :fn #(assoc % :entry (partial serve-explorer (get-access-token)))}
    {:cmds ["maintainer" "map"]
     :error-fn exit-error
     :fn #(assoc % :entry read-maintainer-list)}
diff --git a/maintainers/scripts/activity/explorer/index.html b/maintainers/scripts/activity/explorer/index.html
new file mode 100644
index 000000000000..22bd47c1e8a1
--- /dev/null
+++ b/maintainers/scripts/activity/explorer/index.html
@@ -0,0 +1,76 @@
+<!--
+ *  https://github.com/graphql/graphiql/blob/main/examples/graphiql-cdn/index.html
+-->
+<!doctype html>
+<html lang="en">
+  <head>
+    <title>Github GraphiQL</title>
+    <style>
+      body {
+        height: 100%;
+        margin: 0;
+        width: 100%;
+        overflow: hidden;
+      }
+
+      #graphiql {
+        height: 100vh;
+      }
+    </style>
+    <!--
+      This GraphiQL example depends on Promise and fetch, which are available in
+      modern browsers, but can be "polyfilled" for older browsers.
+      GraphiQL itself depends on React DOM.
+      If you do not want to rely on a CDN, you can host these files locally or
+      include them directly in your favored resource bundler.
+    -->
+    <script
+      crossorigin
+      src="https://unpkg.com/react@18/umd/react.production.min.js"
+    ></script>
+    <script
+      crossorigin
+      src="https://unpkg.com/react-dom@18/umd/react-dom.production.min.js"
+    ></script>
+    <!--
+      These two files can be found in the npm module, however you may wish to
+      copy them directly into your environment, or perhaps include them in your
+      favored resource bundler.
+     -->
+    <script
+      src="https://unpkg.com/graphiql/graphiql.min.js"
+      type="application/javascript"
+    ></script>
+    <link rel="stylesheet" href="https://unpkg.com/graphiql/graphiql.min.css" />
+    <!-- 
+      These are imports for the GraphIQL Explorer plugin.
+     -->
+    <script
+      src="https://unpkg.com/@graphiql/plugin-explorer/dist/index.umd.js"
+      crossorigin
+    ></script>
+
+    <link
+      rel="stylesheet"
+      href="https://unpkg.com/@graphiql/plugin-explorer/dist/style.css"
+    />
+  </head>
+
+  <body>
+    <div id="graphiql">Loading...</div>
+    <script>
+      const root = ReactDOM.createRoot(document.getElementById('graphiql'));
+      const fetcher = GraphiQL.createFetcher({
+          url: '/graphql',
+      });
+      const explorerPlugin = GraphiQLPluginExplorer.explorerPlugin();
+      root.render(
+        React.createElement(GraphiQL, {
+          fetcher,
+          defaultEditorToolsVisibility: true,
+          plugins: [explorerPlugin],
+        }),
+      );
+    </script>
+  </body>
+</html>
