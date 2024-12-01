From: "Boris Bera" <beraboris@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] coredns: format
Date: Sun, 01 Dec 2024 16:36:29 +0000
Message-ID: <360798.patch.0a3902b1d8df@nixpkgs.nixlore.dev>
In-Reply-To: <360798@nixpkgs.nixlore.dev>
References: <360798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360798/commits/0a3902b1d8dffff6d0a0b14226a3f4aed68f785d
X-GitHub-Login: dotboris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coredns/package.nix | 57 +++++++++++++++--------------
 1 file changed, 30 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/co/coredns/package.nix b/pkgs/by-name/co/coredns/package.nix
index 17c13c0d986d..62037dd1a9aa 100644
--- a/pkgs/by-name/co/coredns/package.nix
+++ b/pkgs/by-name/co/coredns/package.nix
@@ -10,9 +10,9 @@
 }:
 
 let
-  attrsToSources = attrs:
-    builtins.map ({repo, version, ...}: "${repo}@${version}") attrs;
-in buildGoModule rec {
+  attrsToSources = attrs: builtins.map ({ repo, version, ... }: "${repo}@${version}") attrs;
+in
+buildGoModule rec {
   pname = "coredns";
   version = "1.11.3";
 
@@ -35,30 +35,33 @@ in buildGoModule rec {
   # Override the go-modules fetcher derivation to fetch plugins
   modBuildPhase = ''
     cp plugin.cfg plugin.cfg.orig
-    ${(lib.concatMapStringsSep "\n" (plugin:
-      let
-        position = plugin.position or "end-of-file";
-        formatPlugin = {name, repo, ...}: "${name}:${repo}";
-      in if position == "end-of-file" then
-        "echo ${formatPlugin plugin} >> plugin.cfg"
-      else if position == "start-of-file" then
-        "sed -i '1i ${formatPlugin plugin}' plugin.cfg"
-      else if lib.hasAttrByPath ["before"] position then
-        "sed -i '/^${position.before}:/i ${formatPlugin plugin}' plugin.cfg"
-      else if lib.hasAttrByPath ["after"] position then
-        "sed -i '/^${position.after}:/a ${formatPlugin plugin}' plugin.cfg"
-      else
-        throw ''
-          Unsupported position value in externalPlugin:
-            ${builtins.toJSON plugin}.
-          Valid values for position attr are:
-            - position = "end-of-file" (the default)
-            - position = "start-of-file"
-            - position.before = "{other plugin}"
-            - position.after = "{other plugin}"
-        ''
-      )
-      externalPlugins)}
+    ${
+      (lib.concatMapStringsSep "\n" (
+        plugin:
+        let
+          position = plugin.position or "end-of-file";
+          formatPlugin = { name, repo, ... }: "${name}:${repo}";
+        in
+        if position == "end-of-file" then
+          "echo ${formatPlugin plugin} >> plugin.cfg"
+        else if position == "start-of-file" then
+          "sed -i '1i ${formatPlugin plugin}' plugin.cfg"
+        else if lib.hasAttrByPath [ "before" ] position then
+          "sed -i '/^${position.before}:/i ${formatPlugin plugin}' plugin.cfg"
+        else if lib.hasAttrByPath [ "after" ] position then
+          "sed -i '/^${position.after}:/a ${formatPlugin plugin}' plugin.cfg"
+        else
+          throw ''
+            Unsupported position value in externalPlugin:
+              ${builtins.toJSON plugin}.
+            Valid values for position attr are:
+              - position = "end-of-file" (the default)
+              - position = "start-of-file"
+              - position.before = "{other plugin}"
+              - position.after = "{other plugin}"
+          ''
+      ) externalPlugins)
+    }
     diff -u plugin.cfg.orig plugin.cfg || true
     for src in ${builtins.toString (attrsToSources externalPlugins)}; do go get $src; done
     GOOS= GOARCH= go generate
