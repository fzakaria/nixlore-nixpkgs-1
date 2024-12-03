From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/loki: fix eval after ccaf4694
Date: Tue, 03 Dec 2024 20:30:00 +0000
Message-ID: <361543.patch.d47140b9bd2e@nixpkgs.nixlore.dev>
In-Reply-To: <361543@nixpkgs.nixlore.dev>
References: <361543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361543/commits/d47140b9bd2ea7b736cb9260785e1fa09599516e
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/loki.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/loki.nix b/nixos/modules/services/monitoring/loki.nix
index 128128008731..892605fa7016 100644
--- a/nixos/modules/services/monitoring/loki.nix
+++ b/nixos/modules/services/monitoring/loki.nix
@@ -96,7 +96,6 @@ in {
       wants = [ "network-online.target" ];
       after = [ "network-online.target" ];
       wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ];
 
       serviceConfig = let
         conf = if cfg.configFile == null
