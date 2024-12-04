From: "Erik Giorgis" <erik.giorgis@richfox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] coredns: assign an optional priority variable to externalPlugins
Date: Wed, 04 Dec 2024 17:40:20 +0000
Message-ID: <361821.patch.b5da7694a58a@nixpkgs.nixlore.dev>
In-Reply-To: <361821@nixpkgs.nixlore.dev>
References: <361821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361821/commits/b5da7694a58adb32adf9a2838fc5891167306bba
X-GitHub-Login: threddast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coredns/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/coredns/package.nix b/pkgs/by-name/co/coredns/package.nix
index 3cda1b6cf1dc..51f8777b3589 100644
--- a/pkgs/by-name/co/coredns/package.nix
+++ b/pkgs/by-name/co/coredns/package.nix
@@ -10,9 +10,9 @@
 
 let
   attrsToPlugins = attrs:
-    builtins.map ({name, repo, version}: "${name}:${repo}") attrs;
+    builtins.map ({name, repo, version, priority ? 1}: "${toString priority}i${name}:${repo}") attrs;
   attrsToSources = attrs:
-    builtins.map ({name, repo, version}: "${repo}@${version}") attrs;
+    builtins.map ({name, repo, version, priority ? 1}: "${repo}@${version}") attrs;
 in buildGoModule rec {
   pname = "coredns";
   version = "1.11.3";
@@ -32,7 +32,7 @@ in buildGoModule rec {
 
   # Override the go-modules fetcher derivation to fetch plugins
   modBuildPhase = ''
-    for plugin in ${builtins.toString (attrsToPlugins externalPlugins)}; do echo $plugin >> plugin.cfg; done
+    for plugin in ${builtins.toString (attrsToPlugins externalPlugins)}; do sed -i "$plugin" plugin.cfg; done
     for src in ${builtins.toString (attrsToSources externalPlugins)}; do go get $src; done
     GOOS= GOARCH= go generate
     go mod vendor
