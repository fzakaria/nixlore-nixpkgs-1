From: "WilliButz" <willibutz@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus-snmp-exporter: fix undefined logPrefix
Date: Sat, 27 Jan 2024 20:01:54 +0000
Message-ID: <284326.patch.3a00809390bc@nixpkgs.nixlore.dev>
In-Reply-To: <284326@nixpkgs.nixlore.dev>
References: <284326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284326/commits/3a00809390bc4b8b6ebc79e2d9ff029fd824aa46
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I added `coerceConfigFile` based on the blackbox exporter module, I
did not notice the missing attribute definition.
---
 nixos/modules/services/monitoring/prometheus/exporters/snmp.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/snmp.nix b/nixos/modules/services/monitoring/prometheus/exporters/snmp.nix
index 840ce493ee81..452cb154bcf6 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/snmp.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/snmp.nix
@@ -3,6 +3,7 @@
 with lib;
 
 let
+  logPrefix = "services.prometheus.exporters.snmp";
   cfg = config.services.prometheus.exporters.snmp;
 
   # This ensures that we can deal with string paths, path types and
