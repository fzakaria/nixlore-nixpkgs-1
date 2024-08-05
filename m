From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zabbix-agent2: allow build on unix
Date: Mon, 05 Aug 2024 13:59:59 +0000
Message-ID: <332494.patch.dbb09784aacb@nixpkgs.nixlore.dev>
In-Reply-To: <332494@nixpkgs.nixlore.dev>
References: <332494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332494/commits/dbb09784aacb13399e39466d4291d3ac7a9d8f69
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zabbix-agent2 can be build from source for macOS[1].

[1]: https://www.zabbix.com/documentation/current/en/manual/installation/install/mac_agent

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/servers/monitoring/zabbix/agent2.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/monitoring/zabbix/agent2.nix b/pkgs/servers/monitoring/zabbix/agent2.nix
index f8d0552ef573..befc1954473e 100644
--- a/pkgs/servers/monitoring/zabbix/agent2.nix
+++ b/pkgs/servers/monitoring/zabbix/agent2.nix
@@ -56,11 +56,11 @@ import ./versions.nix ({ version, hash, vendorHash ? throw "unsupported version
       ln -s $out/bin/zabbix_agent2 $out/sbin/zabbix_agentd
     '';
 
-    meta = with lib; {
+    meta = {
       description = "Enterprise-class open source distributed monitoring solution (client-side agent)";
       homepage = "https://www.zabbix.com/";
-      license = licenses.gpl2Plus;
-      maintainers = [ maintainers.aanderse ];
-      platforms = platforms.linux;
+      license = lib.licenses.gpl2Plus;
+      maintainers = with lib.maintainers; [ aanderse ];
+      platforms = lib.platforms.unix;
     };
   })
