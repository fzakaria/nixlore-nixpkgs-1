From: "Boris Bera" <beraboris@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] coredns: allow specifying position for externalPlugins
Date: Sun, 01 Dec 2024 16:36:28 +0000
Message-ID: <360798.patch.40970ff85ce7@nixpkgs.nixlore.dev>
In-Reply-To: <360798@nixpkgs.nixlore.dev>
References: <360798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360798/commits/40970ff85ce7dd41cf37fae2fa6278720440c6e6
X-GitHub-Login: dotboris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a new `position` attr in `externalPlugins` that allows users
to control where their external plugins are placed in the `plugin.cfg`
file.

Valid values are:

  - `position = "end-of-file"` (the default)
  - `position = "end-of-file"`
  - `position.before = "{other plugin}"`
  - `position.after = "{other plugin}"`
---
 pkgs/by-name/co/coredns/package.nix | 52 ++++++++++++++++-------------
 1 file changed, 29 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/co/coredns/package.nix b/pkgs/by-name/co/coredns/package.nix
index c0c8d6d97acc..17c13c0d986d 100644
--- a/pkgs/by-name/co/coredns/package.nix
+++ b/pkgs/by-name/co/coredns/package.nix
@@ -10,28 +10,9 @@
 }:
 
 let
-  attrsToPlugins =
-    attrs:
-    builtins.map (
-      {
-        name,
-        repo,
-        version,
-      }:
-      "${name}:${repo}"
-    ) attrs;
-  attrsToSources =
-    attrs:
-    builtins.map (
-      {
-        name,
-        repo,
-        version,
-      }:
-      "${repo}@${version}"
-    ) attrs;
-in
-buildGoModule rec {
+  attrsToSources = attrs:
+    builtins.map ({repo, version, ...}: "${repo}@${version}") attrs;
+in buildGoModule rec {
   pname = "coredns";
   version = "1.11.3";
 
@@ -53,7 +34,32 @@ buildGoModule rec {
 
   # Override the go-modules fetcher derivation to fetch plugins
   modBuildPhase = ''
-    for plugin in ${builtins.toString (attrsToPlugins externalPlugins)}; do echo $plugin >> plugin.cfg; done
+    cp plugin.cfg plugin.cfg.orig
+    ${(lib.concatMapStringsSep "\n" (plugin:
+      let
+        position = plugin.position or "end-of-file";
+        formatPlugin = {name, repo, ...}: "${name}:${repo}";
+      in if position == "end-of-file" then
+        "echo ${formatPlugin plugin} >> plugin.cfg"
+      else if position == "start-of-file" then
+        "sed -i '1i ${formatPlugin plugin}' plugin.cfg"
+      else if lib.hasAttrByPath ["before"] position then
+        "sed -i '/^${position.before}:/i ${formatPlugin plugin}' plugin.cfg"
+      else if lib.hasAttrByPath ["after"] position then
+        "sed -i '/^${position.after}:/a ${formatPlugin plugin}' plugin.cfg"
+      else
+        throw ''
+          Unsupported position value in externalPlugin:
+            ${builtins.toJSON plugin}.
+          Valid values for position attr are:
+            - position = "end-of-file" (the default)
+            - position = "start-of-file"
+            - position.before = "{other plugin}"
+            - position.after = "{other plugin}"
+        ''
+      )
+      externalPlugins)}
+    diff -u plugin.cfg.orig plugin.cfg || true
     for src in ${builtins.toString (attrsToSources externalPlugins)}; do go get $src; done
     GOOS= GOARCH= go generate
     go mod vendor
