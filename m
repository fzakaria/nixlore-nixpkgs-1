From: "M0ustach3" <37956764+M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] nixos/crowdsec: removed path modification for service units
Date: Thu, 06 Mar 2025 15:40:29 +0000
Message-ID: <387625.patch.a9fe339b20df@nixpkgs.nixlore.dev>
In-Reply-To: <387625@nixpkgs.nixlore.dev>
References: <387625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387625/commits/a9fe339b20dfb73d8b3dc4f80aec0a457a0066b1
X-GitHub-Login: M0ustach3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/crowdsec.nix | 21 ++++++++++----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
index 071252984f3b..a2a5199d5ce0 100644
--- a/nixos/modules/services/security/crowdsec.nix
+++ b/nixos/modules/services/security/crowdsec.nix
@@ -687,7 +687,6 @@ in
 
         crowdsec = {
           description = "CrowdSec is a free, modern & collaborative behavior detection engine, coupled with a global IP reputation network.";
-          path = [ cscli ];
           wantedBy = [ "multi-user.target" ];
           after = [ "network-online.target" ];
           wants = [ "network-online.target" ];
@@ -728,56 +727,56 @@ in
                   [
                     "#!${pkgs.runtimeShell}"
                     "set -euxo pipefail"
-                    "cscli hub update"
+                    "${lib.getExe cscli} hub update"
                   ]
                   ++ lib.optionals (cfg.hub.collections != [ ]) [
-                    "cscli collections install ${
+                    "${lib.getExe cscli} collections install ${
                       lib.strings.concatMapStringsSep " " (x: lib.escapeShellArg x) cfg.hub.collections
                     }"
                   ]
                   ++ lib.optionals (cfg.hub.scenarios != [ ]) [
-                    "cscli scenarios install ${
+                    "${lib.getExe cscli} scenarios install ${
                       lib.strings.concatMapStringsSep " " (x: lib.escapeShellArg x) cfg.hub.scenarios
                     }"
                   ]
                   ++ lib.optionals (cfg.hub.parsers != [ ]) [
-                    "cscli parsers install ${
+                    "${lib.getExe cscli} parsers install ${
                       lib.strings.concatMapStringsSep " " (x: lib.escapeShellArg x) cfg.hub.parsers
                     }"
                   ]
                   ++ lib.optionals (cfg.hub.postOverflows != [ ]) [
-                    "cscli postoverflows install ${
+                    "${lib.getExe cscli} postoverflows install ${
                       lib.strings.concatMapStringsSep " " (x: lib.escapeShellArg x) cfg.hub.postOverflows
                     }"
                   ]
                   ++ lib.optionals (cfg.hub.appSecConfigs != [ ]) [
-                    "cscli appsec-configs install ${
+                    "${lib.getExe cscli} appsec-configs install ${
                       lib.strings.concatMapStringsSep " " (x: lib.escapeShellArg x) cfg.hub.appSecConfigs
                     }"
                   ]
                   ++ lib.optionals (cfg.hub.appSecRules != [ ]) [
-                    "cscli appsec-rules install ${
+                    "${lib.getExe cscli} appsec-rules install ${
                       lib.strings.concatMapStringsSep " " (x: lib.escapeShellArg x) cfg.hub.appSecRules
                     }"
                   ]
                   ++ lib.optionals (cfg.settings.general.api.server.enable) [
                     ''
                       if [ ! -s "${cfg.settings.general.api.client.credentials_path}" ]; then
-                        cscli machine add "${cfg.name}" --auto
+                        ${lib.getExe cscli} machine add "${cfg.name}" --auto
                       fi
                     ''
                   ]
                   ++ lib.optionals (capiFile != null) [
                     ''
                       if ! grep -q password "${capiFile}" ]; then
-                        cscli capi register
+                        ${lib.getExe cscli} capi register
                       fi
                     ''
                   ]
                   ++ lib.optionals (tokenFile != null) [
                     ''
                       if [ ! -e "${tokenFile}" ]; then
-                        cscli console enroll "$(cat ${tokenFile})" --name ${cfg.name}
+                        ${lib.getExe cscli} console enroll "$(cat ${tokenFile})" --name ${cfg.name}
                       fi
                     ''
                   ];
