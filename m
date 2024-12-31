From: "Kiara Grouwstra" <kiara.grouwstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentofu: move the plugin patch from `plugins` to `withPlugins`
Date: Tue, 31 Dec 2024 20:22:40 +0000
Message-ID: <369770.patch.805efe43b6a1@nixpkgs.nixlore.dev>
In-Reply-To: <369770@nixpkgs.nixlore.dev>
References: <369770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369770/commits/805efe43b6a1a495bdd69588fe6c607c6af3b81a
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

makes it easier to transparently swap out terraform/opentofu.
---
 pkgs/by-name/op/opentofu/package.nix | 29 ++++++++++++----------------
 1 file changed, 12 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/op/opentofu/package.nix b/pkgs/by-name/op/opentofu/package.nix
index 0bfd3d076189..54c854b6f5c5 100644
--- a/pkgs/by-name/op/opentofu/package.nix
+++ b/pkgs/by-name/op/opentofu/package.nix
@@ -99,10 +99,17 @@ let
     in
     test;
 
-  plugins =
-    lib.mapAttrs
-      (
-        _: provider:
+  plugins = removeAttrs terraform-providers [
+    "override"
+    "overrideDerivation"
+    "recurseForDerivations"
+  ];
+
+  withPlugins =
+    plugins:
+    let
+      actualPlugins = lib.lists.map (
+        provider:
         if provider ? override then
           # use opentofu plugin registry over terraform's
           provider.override (oldArgs: {
@@ -116,19 +123,7 @@ let
           })
         else
           provider
-      )
-      (
-        removeAttrs terraform-providers [
-          "override"
-          "overrideDerivation"
-          "recurseForDerivations"
-        ]
-      );
-
-  withPlugins =
-    plugins:
-    let
-      actualPlugins = plugins package.plugins;
+      ) (plugins package.plugins);
 
       # Wrap PATH of plugins propagatedBuildInputs, plugins may have runtime dependencies on external binaries
       wrapperInputs = lib.unique (
