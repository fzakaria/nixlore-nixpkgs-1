From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimUtils: make sure directly added plugins are not overrided by dependencies
Date: Wed, 13 Nov 2024 14:55:46 +0000
Message-ID: <355680.patch.cc7ff5ea7faa@nixpkgs.nixlore.dev>
In-Reply-To: <355680@nixpkgs.nixlore.dev>
References: <355680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355680/commits/cc7ff5ea7faa4ece690e1af12aaf5c9d81701287
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/vim-utils.nix         | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/vim-utils.nix b/pkgs/applications/editors/vim/plugins/vim-utils.nix
index d201ed239205..fe2eeb3cfa34 100644
--- a/pkgs/applications/editors/vim/plugins/vim-utils.nix
+++ b/pkgs/applications/editors/vim/plugins/vim-utils.nix
@@ -154,13 +154,18 @@ let
     # make sure all the dependencies of the plugin are also derivations
     drv // { dependencies = map (pluginToDrv knownPlugins) (drv.dependencies or [ ]); };
 
-  # transitive closure of plugin dependencies (plugin needs to be a derivation)
-  transitiveClosure =
-    plugin:
-    [ plugin ]
-    ++ (lib.unique (builtins.concatLists (map transitiveClosure plugin.dependencies or [ ])));
-
-  findDependenciesRecursively = plugins: lib.concatMap transitiveClosure plugins;
+  findDependenciesRecursively =
+    plugins:
+    if plugins == [ ] then
+      [ ]
+    else
+      let
+        # reverse so lib.unique prefers the last duplicate plugin instead of the first one
+        getPluginDependencies = plugin: lib.reverseList (plugin.dependencies or [ ]);
+      in
+      lib.unique (
+        (findDependenciesRecursively (lib.concatLists (map getPluginDependencies plugins))) ++ plugins
+      );
 
   vamDictToNames =
     x: if builtins.isString x then [ x ] else (lib.optional (x ? name) x.name) ++ (x.names or [ ]);
