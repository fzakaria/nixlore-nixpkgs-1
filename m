From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zabbix-agent: allow build on unix
Date: Mon, 05 Aug 2024 14:00:00 +0000
Message-ID: <332494.patch.9725143e606f@nixpkgs.nixlore.dev>
In-Reply-To: <332494@nixpkgs.nixlore.dev>
References: <332494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332494/commits/9725143e606fb0655161c4b8da1beb23ed287a60
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/servers/monitoring/zabbix/agent.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/monitoring/zabbix/agent.nix b/pkgs/servers/monitoring/zabbix/agent.nix
index 3836732908c7..f87ddf4c92b2 100644
--- a/pkgs/servers/monitoring/zabbix/agent.nix
+++ b/pkgs/servers/monitoring/zabbix/agent.nix
@@ -33,11 +33,11 @@ import ./versions.nix ({ version, hash, ... }:
       cp conf/zabbix_agentd/*.conf $out/etc/zabbix_agentd.conf.d/
     '';
 
-    meta = with lib; {
+    meta = {
       description = "Enterprise-class open source distributed monitoring solution (client-side agent)";
       homepage = "https://www.zabbix.com/";
-      license = licenses.gpl2Plus;
-      maintainers = with maintainers; [ mmahut psyanticy ];
-      platforms = platforms.linux;
+      license = lib.licenses.gpl2Plus;
+      maintainers = with lib.maintainers; [ mmahut psyanticy ];
+      platforms = lib.platforms.unix;
     };
   })
