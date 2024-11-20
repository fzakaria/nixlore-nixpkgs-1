From: "Mirza Arnaut" <mirza.arnaut45@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ssh-tpm-agent: init
Date: Wed, 20 Nov 2024 00:22:17 +0000
Message-ID: <357437.patch.3ce46736ee43@nixpkgs.nixlore.dev>
In-Reply-To: <357437@nixpkgs.nixlore.dev>
References: <357437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357437/commits/3ce46736ee4371e46c4a79eaade85f835c18fd70
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../services/security/ssh-tpm-agent.nix       | 164 ++++++++++++++++++
 2 files changed, 165 insertions(+)
 create mode 100644 nixos/modules/services/security/ssh-tpm-agent.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 98340036f7b6..79198c2dbd0c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1332,6 +1332,7 @@
   ./services/security/physlock.nix
   ./services/security/shibboleth-sp.nix
   ./services/security/sks.nix
+  ./services/security/ssh-tpm-agent.nix
   ./services/security/sshguard.nix
   ./services/security/sslmate-agent.nix
   ./services/security/step-ca.nix
diff --git a/nixos/modules/services/security/ssh-tpm-agent.nix b/nixos/modules/services/security/ssh-tpm-agent.nix
new file mode 100644
index 000000000000..86518035b9d0
--- /dev/null
+++ b/nixos/modules/services/security/ssh-tpm-agent.nix
@@ -0,0 +1,164 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+{
+  meta.maintainers = with lib.maintainers; [ arunoruto ];
+
+  options.services.ssh-tpm-agent = {
+    enable = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Start the SSH TPM agent on login.
+      '';
+    };
+
+    package = lib.mkPackageOption pkgs "ssh-tpm-agent" { };
+
+    hostSocket = lib.mkOption {
+      type = lib.types.str;
+      default = "/var/tmp/ssh-tpm-agent.sock";
+      description = ''
+        Location of the ssh-tpm-agent socket.
+      '';
+    };
+
+    userProxyPath = lib.mkOption {
+      type = lib.types.str;
+      default = if config.services.gnome.gnome-keyring.enable then "keyring/ssh" else "";
+      description = "Path relative to the runtime root (`$XDG_RUNTIME_DIR`) to be proxied to";
+    };
+  };
+
+  config =
+    let
+      cfg = config.services.ssh-tpm-agent;
+      proxy-set = lib.stringLength cfg.userProxyPath > 0;
+    in
+    lib.mkIf cfg.enable {
+      security.tpm2 = {
+        enable = lib.mkDefault true;
+        pkcs11.enable = lib.mkDefault true;
+      };
+
+      environment = {
+        systemPackages = [ cfg.package ];
+        # Set variable for POSIX complient shells
+        extraInit = lib.optionalString proxy-set ''
+          export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-tpm-agent.sock"
+        '';
+      };
+
+      systemd = {
+        packages = [ cfg.package ];
+
+        # System services
+        services = {
+          ssh-tpm-genkeys = rec {
+            description = "SSH TPM Key Generation";
+            unitConfig = {
+              Description = description;
+              ConditionPathExists = [
+                "|!/etc/ssh/ssh_tpm_host_ecdsa_key.tpm"
+                "|!/etc/ssh/ssh_tpm_host_ecdsa_key.pub"
+                "|!/etc/ssh/ssh_tpm_host_rsa_key.tpm"
+                "|!/etc/ssh/ssh_tpm_host_rsa_key.pub"
+              ];
+            };
+            serviceConfig = {
+              Type = "oneshot";
+              ExecStart = ''${cfg.package}/bin/ssh-tpm-keygen -A'';
+              RemainAfterExit = "yes";
+            };
+          };
+
+          ssh-tpm-agent = {
+            unitConfig = {
+              ConditionEnvironment = "!SSH_AGENT_PID";
+              Description = "ssh-tpm-agent service";
+              Documentation = "man:ssh-agent(1) man:ssh-add(1) man:ssh(1)";
+              Wants = "ssh-tpm-genkeys.service";
+              After = [
+                "ssh-tpm-genkeys.service"
+                "network.target"
+                "sshd.target"
+              ];
+              Requires = "ssh-tpm-agent.socket";
+            };
+
+            serviceConfig = {
+              ExecStart = "${cfg.package}/bin/ssh-tpm-agent -d -l ${cfg.hostSocket} --key-dir /etc/ssh";
+              PassEnvironment = "SSH_AGENT_PID";
+              KillMode = "process";
+              Restart = "always";
+            };
+
+            wantedBy = [ "multi-user.target" ];
+          };
+        };
+        sockets = {
+          ssh-tpm-agent = {
+            unitConfig = {
+              Description = "SSH TPM agent socket";
+              Documentation = "man:ssh-agent(1) man:ssh-add(1) man:ssh(1)";
+            };
+
+            socketConfig = {
+              ListenStream = cfg.hostSocket;
+              SocketMode = "0600";
+              Service = "ssh-tpm-agent.service";
+            };
+
+            wantedBy = [ "sockets.target" ];
+          };
+        };
+
+        # User services
+        user = {
+          services.ssh-tpm-agent = {
+            unitConfig = {
+              ConditionEnvironment = "!SSH_AGENT_PID";
+              Description = "ssh-tpm-agent service";
+              Documentation = "man:ssh-agent(1) man:ssh-add(1) man:ssh(1)";
+              Requires = "ssh-tpm-agent.socket";
+            };
+
+            serviceConfig = {
+              Environment = "SSH_AUTH_SOCK=%t/ssh-tpm-agent.sock";
+              ExecStart =
+                "${cfg.package}/bin/ssh-tpm-agent -d" + lib.optionalString proxy-set " -A %t/${cfg.userProxyPath}";
+              PassEnvironment = "SSH_AGENT_PID";
+              SuccessExitStatus = "2";
+              Type = "simple";
+            };
+
+            wantedBy = [ "default.target" ];
+          };
+
+          sockets.ssh-tpm-agent = {
+            unitConfig = {
+              Description = "SSH TPM agent socket";
+              Documentation = "man:ssh-agent(1) man:ssh-add(1) man:ssh(1)";
+            };
+
+            socketConfig = {
+              ListenStream = "%t/ssh-tpm-agent.sock";
+              SocketMode = "0600";
+              Service = "ssh-tpm-agent.service";
+            };
+
+            wantedBy = [ "sockets.target" ];
+          };
+        };
+      };
+
+      services.openssh.extraConfig = ''
+        HostKeyAgent ${cfg.hostSocket}
+        HostKey /etc/ssh/ssh_tpm_host_ecdsa_key.pub
+        HostKey /etc/ssh/ssh_tpm_host_rsa_key.pub
+      '';
+    };
+}
