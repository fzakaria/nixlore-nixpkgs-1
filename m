From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vouch-proxy: init
Date: Wed, 27 Mar 2024 02:51:59 +0000
Message-ID: <299381.patch.f63192c80d9a@nixpkgs.nixlore.dev>
In-Reply-To: <299381@nixpkgs.nixlore.dev>
References: <299381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299381/commits/f63192c80d9aeb46a985a398a94da2f1db337db0
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/security/vouch-proxy.nix | 145 ++++++++++++++++++
 2 files changed, 146 insertions(+)
 create mode 100644 nixos/modules/services/security/vouch-proxy.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 439341f44357..9aa669eeb587 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1241,6 +1241,7 @@
   ./services/security/vault.nix
   ./services/security/vault-agent.nix
   ./services/security/vaultwarden/default.nix
+  ./services/security/vouch-proxy.nix
   ./services/security/yubikey-agent.nix
   ./services/system/automatic-timezoned.nix
   ./services/system/bpftune.nix
diff --git a/nixos/modules/services/security/vouch-proxy.nix b/nixos/modules/services/security/vouch-proxy.nix
new file mode 100644
index 000000000000..7639f7ba6dd7
--- /dev/null
+++ b/nixos/modules/services/security/vouch-proxy.nix
@@ -0,0 +1,145 @@
+{ config, pkgs, lib, ... }:
+
+let
+  cfg = config.services.vouch-proxy;
+
+  yaml = pkgs.formats.yaml { };
+  configFile = yaml.generate "vouch-proxy-config.yaml" cfg.settings;
+in
+{
+  options.services.vouch-proxy = {
+    enable = lib.mkEnableOption "vouch-proxy";
+
+    package = lib.mkPackageOption pkgs "vouch-proxy" { };
+
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      description = lib.mdDoc ''
+        Environment file as defined in {manpage}`systemd.exec(5)`.
+      '';
+      example = "/run/keys/vouch-proxy";
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Open ports in the firewall for vouch-proxy.";
+    };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = yaml.type;
+
+        options = {
+          vouch = {
+            listen = lib.mkOption {
+              type = lib.types.str;
+              default = "127.0.0.1";
+              description = "Hostname or IP to listen on.";
+              example = "[::1]";
+            };
+
+            port = lib.mkOption {
+              type = lib.types.port;
+              default = 9090;
+              description = "HTTP port to listen on.";
+            };
+          };
+        };
+      };
+      default = { };
+      description = lib.mdDoc ''
+        Attrset that is converted and passed as config file.
+        Available options can be found
+        [here](https://github.com/vouch/vouch-proxy/blob/master/config/config.yml_example).
+
+        Secret values can be passed through the
+        [](#opt-services.vouch-proxy.environmentFile).
+      '';
+      example = lib.literalExpression ''
+        {
+            vouch = {
+              listen = "127.0.0.1";
+              port = 9090;
+              allowAllUsers = true;
+              cookie.secure = true;
+              cookie.domain = "mydomain.tld";
+            };
+
+            oauth = {
+              provider = "oidc";
+              client_id = "my_client_id";
+              auth_url = "https://sso.mydomain.tld/realms/myrealm/protocol/openid-connect/auth";
+              token_url = "https://sso.mydomain.tld/realms/myrealm/protocol/openid-connect/token";
+              user_info_url = "https://sso.mydomain.tld/realms/myrealm/protocol/openid-connect/userinfo";
+              scopes = [ "openid" "email" "profile" ];
+              callback_url = "https://vouch.mydoamin.tld/auth";
+              code_challenge_method = "S256";
+            };
+        }
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.vouch-proxy = {
+      description = "Vouch Proxy";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        Type = "idle";
+        KillSignal = "SIGINT";
+        ExecStart = "${cfg.package}/bin/vouch-proxy -config ${configFile}";
+        Restart = "on-failure";
+        RestartSec = 5;
+        StartLimitBurst = 3;
+
+        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) [ cfg.environmentFile ];
+
+        # hardening
+        DynamicUser = true;
+        CapabilityBoundingSet = "";
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+        ];
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectSystem = "strict";
+        MemoryDenyWriteExecute = true;
+        LockPersonality = true;
+        RemoveIPC = true;
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+          "~@resources"
+        ];
+        SystemCallErrorNumber = "EPERM";
+        ProtectProc = "invisible";
+        ProtectHostname = true;
+        ProcSubset = "pid";
+      };
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.settings.vouch.port ];
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ newam ];
+}
