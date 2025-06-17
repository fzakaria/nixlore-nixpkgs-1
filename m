From: "bstanderline" <153822813+bstanderline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zabbix: override php version for zabbix 6
Date: Tue, 17 Jun 2025 16:31:58 +0000
Message-ID: <417602.patch.f18e8bfe9052@nixpkgs.nixlore.dev>
In-Reply-To: <417602@nixpkgs.nixlore.dev>
References: <417602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417602/commits/f18e8bfe90523e14ecc8ffa26c9d1255241b9dae
X-GitHub-Login: bstanderline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/zabbix.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-apps/zabbix.nix b/nixos/modules/services/web-apps/zabbix.nix
index 8076361440d7..a655115c83b9 100644
--- a/nixos/modules/services/web-apps/zabbix.nix
+++ b/nixos/modules/services/web-apps/zabbix.nix
@@ -280,6 +280,8 @@ in
     services.phpfpm.pools.zabbix = {
       inherit user;
       group = config.services.${cfg.frontend}.group;
+      phpPackage =
+        if cfg.package == pkgs.zabbix.web then pkgs.php83 else config.services.phpfpm.phpPackage;
       phpOptions = ''
         # https://www.zabbix.com/documentation/current/manual/installation/install
         memory_limit = 128M
