From: "Jeshua Lin" <jeslinmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coredns: allow customizable plugin ordering
Date: Tue, 07 May 2024 07:30:14 +0000
Message-ID: <309763.patch.7754f23eadcd@nixpkgs.nixlore.dev>
In-Reply-To: <309763@nixpkgs.nixlore.dev>
References: <309763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309763/commits/7754f23eadcd9f5365808630af8b060cf7e360de
X-GitHub-Login: jeslinmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dns/coredns/default.nix | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/servers/dns/coredns/default.nix b/pkgs/servers/dns/coredns/default.nix
index 994b584232ae..2f1f996c6821 100644
--- a/pkgs/servers/dns/coredns/default.nix
+++ b/pkgs/servers/dns/coredns/default.nix
@@ -7,12 +7,7 @@
 , vendorHash ? "sha256-tp22jj6DNnYFQhtAFW2uLo10ty//dyNqIDH2egDgbOw="
 }:
 
-let
-  attrsToPlugins = attrs:
-    builtins.map ({name, repo, version}: "${name}:${repo}") attrs;
-  attrsToSources = attrs:
-    builtins.map ({name, repo, version}: "${repo}@${version}") attrs;
-in buildGoModule rec {
+buildGoModule rec {
   pname = "coredns";
   version = "1.11.1";
 
@@ -30,9 +25,17 @@ in buildGoModule rec {
   outputs = [ "out" "man" ];
 
   # Override the go-modules fetcher derivation to fetch plugins
-  modBuildPhase = ''
-    for plugin in ${builtins.toString (attrsToPlugins externalPlugins)}; do echo $plugin >> plugin.cfg; done
-    for src in ${builtins.toString (attrsToSources externalPlugins)}; do go get $src; done
+  modBuildPhase = lib.concatMapStrings
+    ({ name, repo, before ? "", ... }:
+      "sed -i '${if before != "" then "/^${before}:.*$/" else "$"}i ${name}:${repo}' plugin.cfg;"
+    )
+    externalPlugins
+  + lib.concatMapStrings
+    ({ repo, version, ... }:
+      "go get ${repo}@${version}"
+    )
+    externalPlugins
+  + '';
     GOOS= GOARCH= go generate
     go mod vendor
   '';
