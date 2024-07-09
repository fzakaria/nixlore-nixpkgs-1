From: "Victor Nawothnig" <Victor.Nawothnig+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openldap-exporter: Set persistent user
Date: Tue, 09 Jul 2024 09:49:12 +0000
Message-ID: <325796.patch.c5fc35732a44@nixpkgs.nixlore.dev>
In-Reply-To: <325796@nixpkgs.nixlore.dev>
References: <325796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325796/commits/c5fc35732a4467badd8f94a59143d7aa308f91ac
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/monitoring/prometheus/exporters/openldap.nix        | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/openldap.nix b/nixos/modules/services/monitoring/prometheus/exporters/openldap.nix
index bb65bd270933..a447e618bfdf 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/openldap.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/openldap.nix
@@ -53,6 +53,7 @@ in {
     };
   };
   serviceOpts.serviceConfig = {
+    DynamicUser = false;
     ExecStart = ''
       ${pkgs.prometheus-openldap-exporter}/bin/openldap_exporter \
         --promAddr ${cfg.listenAddress}:${toString cfg.port} \
