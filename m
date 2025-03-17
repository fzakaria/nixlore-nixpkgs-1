From: "Paul Brussee" <brussee@live.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] nixos/gitlab: do not set default http(s) port number of gitlab registry explicitly
Date: Mon, 17 Mar 2025 20:56:29 +0000
Message-ID: <390765.patch.87d6dda6bd13@nixpkgs.nixlore.dev>
In-Reply-To: <390765@nixpkgs.nixlore.dev>
References: <390765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390765/commits/87d6dda6bd13163f59661d8e9428322c2e016a85
X-GitHub-Login: StoppingBuck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The external port number is part of the external url of the gitlab registry. By setting `port = null;` the port won't be part of the external url.
For example:
(Before this change:) `registry.gitlab.example.com:443` and `registry.gitlab.example.com:80` will become (after this change:) `registry.gitlab.example.com` for HTTPS and HTTP respectively.
---
 nixos/modules/services/misc/gitlab.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index bccf853c7096..4d2571f49e3f 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -157,7 +157,12 @@ let
       registry = lib.optionalAttrs cfg.registry.enable {
         enabled = true;
         host = cfg.registry.externalAddress;
-        port = cfg.registry.externalPort;
+        port = if (
+            cfg.registry.externalPort == 80 && !cfg.https
+          ) || (
+            cfg.registry.externalPort == 443 && cfg.https
+          ) then null
+          else cfg.registry.externalPort;
         key = cfg.registry.keyFile;
         api_url = "http://${config.services.dockerRegistry.listenAddress}:${toString config.services.dockerRegistry.port}/";
         issuer = cfg.registry.issuer;
