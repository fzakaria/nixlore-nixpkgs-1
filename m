From: "Paul Brussee" <brussee@live.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] feat: do not show default port in external url
Date: Fri, 07 Mar 2025 16:10:28 +0000
Message-ID: <387946.patch.8f98b16a86f2@nixpkgs.nixlore.dev>
In-Reply-To: <387946@nixpkgs.nixlore.dev>
References: <387946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387946/commits/8f98b16a86f236f53067280647641cb86ed9f83c
X-GitHub-Login: brussee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
