From: "Yu Ishii" <asbish@hobbyhorsemodels.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/prometheus-snmp-exporter: add a parameter implicitly
Date: Wed, 05 Jun 2024 16:00:22 +0000
Message-ID: <317488.patch.f210aaf4ca00@nixpkgs.nixlore.dev>
In-Reply-To: <317488@nixpkgs.nixlore.dev>
References: <317488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317488/commits/f210aaf4ca0036adbff08b968227f27fd3481212
X-GitHub-Login: asbish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change to adding `--config.expand-environment-variables` parameter to
`ExecStart` if `environmentFile` option is set.
---
 .../services/monitoring/prometheus/exporters/snmp.nix      | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/snmp.nix b/nixos/modules/services/monitoring/prometheus/exporters/snmp.nix
index 804fa6fdaceb..c647aba95499 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/snmp.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/snmp.nix
@@ -100,8 +100,9 @@ in
 
         For variables to use see [Prometheus Configuration](https://github.com/prometheus/snmp_exporter#prometheus-configuration).
 
-        Besides setting the filepath for this option, you also need to add
-        flag `--config.expand-environment-variables` to `extraFlags`.
+        If the file path is set to this option, the parameter
+        `--config.expand-environment-variables` is implicitly added to
+        `ExecStart`.
 
         Note that this file needs to be available on the host on which
         this exporter is running.
@@ -122,6 +123,8 @@ in
       ExecStart = ''
         ${pkgs.prometheus-snmp-exporter}/bin/snmp_exporter \
           --config.file=${escapeShellArg configFile} \
+          ${lib.optionalString (cfg.environmentFile != null)
+            "--config.expand-environment-variables"} \
           --log.format=${escapeShellArg cfg.logFormat} \
           --log.level=${cfg.logLevel} \
           --web.listen-address=${cfg.listenAddress}:${toString cfg.port} \
