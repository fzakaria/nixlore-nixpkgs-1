From: "joris" <joris@kyon.local>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] services/squid: explicit usage of coreutils' kill on ExecReload
Date: Fri, 17 Nov 2023 13:03:03 +0000
Message-ID: <268110.patch.18f3c1fb556e@nixpkgs.nixlore.dev>
In-Reply-To: <268110@nixpkgs.nixlore.dev>
References: <268110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268110/commits/18f3c1fb556e77e6e48fad880c023e74e5ffbe49
X-GitHub-Login: tyxieblub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/squid.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/squid.nix b/nixos/modules/services/networking/squid.nix
index 914cd7f320c9..f93bcf19f2b3 100644
--- a/nixos/modules/services/networking/squid.nix
+++ b/nixos/modules/services/networking/squid.nix
@@ -176,7 +176,7 @@ in
       serviceConfig = {
         PIDFile="/run/squid.pid";
         ExecStart  = "${cfg.package}/bin/squid --foreground -YCs -f ${squidConfig}";
-        ExecReload="kill -HUP $MAINPID";
+        ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
         KillMode="mixed";
         NotifyAccess="all";
       };
