From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/mobilizon: restart mobilizon-postgresql service on-failure
Date: Wed, 19 Feb 2025 11:53:32 +0000
Message-ID: <383362.patch.87124a75de03@nixpkgs.nixlore.dev>
In-Reply-To: <383362@nixpkgs.nixlore.dev>
References: <383362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383362/commits/87124a75de0374be5182dd20144a8c448b03cd28
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The motivation behind this is that sometimes postgresql signals
readiness to systemd, even though it doesn't accept yet connections.
---
 nixos/modules/services/web-apps/mobilizon.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/mobilizon.nix b/nixos/modules/services/web-apps/mobilizon.nix
index c78f7104715d..539f64ba94c6 100644
--- a/nixos/modules/services/web-apps/mobilizon.nix
+++ b/nixos/modules/services/web-apps/mobilizon.nix
@@ -393,6 +393,7 @@ in
       serviceConfig = {
         Type = "oneshot";
         User = config.services.postgresql.superUser;
+        Restart = "on-failure";
       };
     };
 
