From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cloudflare-dyndns: fix missing home error
Date: Sat, 01 Mar 2025 21:04:34 +0000
Message-ID: <386211.patch.4fac92529970@nixpkgs.nixlore.dev>
In-Reply-To: <386211@nixpkgs.nixlore.dev>
References: <386211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386211/commits/4fac92529970a3b84659260e32bb5cfc0d0afb04
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/cloudflare-dyndns.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/cloudflare-dyndns.nix b/nixos/modules/services/networking/cloudflare-dyndns.nix
index e6e9388dd22b..4e2684b39d43 100644
--- a/nixos/modules/services/networking/cloudflare-dyndns.nix
+++ b/nixos/modules/services/networking/cloudflare-dyndns.nix
@@ -92,6 +92,7 @@ in
           DynamicUser = true;
           StateDirectory = "cloudflare-dyndns";
           EnvironmentFile = cfg.apiTokenFile;
+          Environment = [ "XDG_CACHE_HOME=%S/cloudflare-dyndns/.cache" ];
           ExecStart =
             let
               args =
