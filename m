From: "teidesu" <alina@tei.su>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coredns: fixed plugin installation and added vendor hash assertion
Date: Wed, 10 Jan 2024 05:07:48 +0000
Message-ID: <279967.patch.7bcb9ccbe890@nixpkgs.nixlore.dev>
In-Reply-To: <279967@nixpkgs.nixlore.dev>
References: <279967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279967/commits/7bcb9ccbe890c5bf546bd3141eece5358ecfb768
X-GitHub-Login: teidesu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dns/coredns/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/dns/coredns/default.nix b/pkgs/servers/dns/coredns/default.nix
index c5e3a9445557..8f3c47226b20 100644
--- a/pkgs/servers/dns/coredns/default.nix
+++ b/pkgs/servers/dns/coredns/default.nix
@@ -1,12 +1,17 @@
+let
+  defaultVendorHash = "sha256-tp22jj6DNnYFQhtAFW2uLo10ty//dyNqIDH2egDgbOw=";
+in
 { lib
 , stdenv
 , buildGoModule
 , fetchFromGitHub
 , installShellFiles
 , externalPlugins ? []
-, vendorHash ? "sha256-tp22jj6DNnYFQhtAFW2uLo10ty//dyNqIDH2egDgbOw="
+, vendorHash ? defaultVendorHash
 }:
 
+assert lib.assertMsg (builtins.length externalPlugins > 0 -> vendorHash != defaultVendorHash) "Vendor hash must be changed when using external plugins";
+
 let
   attrsToPlugins = attrs:
     builtins.map ({name, repo, version}: "${name}:${repo}") attrs;
@@ -34,6 +39,7 @@ in buildGoModule rec {
     for plugin in ${builtins.toString (attrsToPlugins externalPlugins)}; do echo $plugin >> plugin.cfg; done
     for src in ${builtins.toString (attrsToSources externalPlugins)}; do go get $src; done
     GOOS= GOARCH= go generate
+    go get
     go mod vendor
   '';
 
