From: "Erik Giorgis" <erik.giorgis@richfox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] coredns: if no priority is specified, append externalPlugin at the end of plugin.cfg
Date: Wed, 04 Dec 2024 17:40:22 +0000
Message-ID: <361821.patch.260a5f177a7a@nixpkgs.nixlore.dev>
In-Reply-To: <361821@nixpkgs.nixlore.dev>
References: <361821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361821/commits/260a5f177a7a7db2a68589739f547bcfb54cac0f
X-GitHub-Login: threddast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coredns/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/coredns/package.nix b/pkgs/by-name/co/coredns/package.nix
index 7af619b7f5db..02d13193a8b1 100644
--- a/pkgs/by-name/co/coredns/package.nix
+++ b/pkgs/by-name/co/coredns/package.nix
@@ -11,11 +11,11 @@
 let
   attrsToPlugins = attrs:
     let
-        sortedAttrs = lib.sort (a: b: (a.priority or 1) > (b.priority or 1)) attrs;
+        sortedAttrs = lib.sort (a: b: (a.priority or 0) > (b.priority or 0)) attrs;
     in
-        builtins.map ({name, repo, version, priority ? 1}: "${toString priority}i${name}:${repo}") sortedAttrs;
+        builtins.map ({name, repo, version, priority ? 0}: "${toString priority}i${name}:${repo}") sortedAttrs;
   attrsToSources = attrs:
-    builtins.map ({name, repo, version, priority ? 1}: "${repo}@${version}") attrs;
+    builtins.map ({name, repo, version, priority ? 0}: "${repo}@${version}") attrs;
 in buildGoModule rec {
   pname = "coredns";
   version = "1.11.3";
@@ -34,8 +34,16 @@ in buildGoModule rec {
   outputs = [ "out" "man" ];
 
   # Override the go-modules fetcher derivation to fetch plugins
+  # If a priority is set, the plugin will be inserted at that line number in the plugin.cfg
+  # otherwise it will be appended to the end of the file
   modBuildPhase = ''
-    for plugin in ${builtins.toString (attrsToPlugins externalPlugins)}; do sed -i "$plugin" plugin.cfg; done
+    for plugin in ${builtins.toString (attrsToPlugins externalPlugins)}; do
+      if [[ "$plugin" == 0i* ]]; then
+        echo "''${plugin:2}" >> plugin.cfg
+      else
+        sed -i "$plugin" plugin.cfg
+      fi
+    done
     for src in ${builtins.toString (attrsToSources externalPlugins)}; do go get $src; done
     GOOS= GOARCH= go generate
     go mod vendor
