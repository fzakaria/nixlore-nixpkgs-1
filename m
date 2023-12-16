From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixos/ssh3-server: init
Date: Sat, 16 Dec 2023 11:33:21 +0000
Message-ID: <274704.patch.43c45f828393@nixpkgs.nixlore.dev>
In-Reply-To: <274704@nixpkgs.nixlore.dev>
References: <274704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274704/commits/43c45f828393444edd3df30cdc2b2bbba0ed64be
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Tom Hubrecht <Tom-Hubrecht@users.noreply.github.com>
---
 nixos/modules/module-list.nix                 |   1 +
 .../services/networking/ssh/ssh3-server.nix   | 102 ++++++++++++++++++
 2 files changed, 103 insertions(+)
 create mode 100644 nixos/modules/services/networking/ssh/ssh3-server.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a008c3c5bdea..c5f86591372e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1180,6 +1180,7 @@
   ./services/networking/squid.nix
   ./services/networking/ssh/lshd.nix
   ./services/networking/ssh/sshd.nix
+  ./services/networking/ssh/ssh3-server.nix
   ./services/networking/sslh.nix
   ./services/networking/strongswan-swanctl/module.nix
   ./services/networking/strongswan.nix
diff --git a/nixos/modules/services/networking/ssh/ssh3-server.nix b/nixos/modules/services/networking/ssh/ssh3-server.nix
new file mode 100644
index 000000000000..ace289720ff4
--- /dev/null
+++ b/nixos/modules/services/networking/ssh/ssh3-server.nix
@@ -0,0 +1,102 @@
+{ pkgs, config, lib, utils, ... }:
+let
+  inherit (lib)
+    concatLists
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    types;
+  inherit (utils) escapeSystemdExecArgs;
+  cfg = config.services.ssh3-server;
+  acmeDirectory = config.security.acme.certs.${cfg.domain}.directory;
+in
+  {
+    options.services.ssh3-server = {
+      enable = mkEnableOption "ssh3-server, a SSH3 (QUIC+TLS 1.3) server for secure remote logins";
+
+      package = mkPackageOption pkgs "ssh3" { };
+      listenAddresses = mkOption {
+        type = with types; listOf (submodule {
+          options = {
+            addr = mkOption {
+              type = str;
+              description = ''
+                Host, IPv4 or IPv6 address to listen to.
+              '';
+            };
+            port = mkOption {
+              type = port;
+              description = ''
+                Port to listen to.
+              '';
+            };
+          };
+        });
+        # Keep 22 or 443... ?
+        default = [ { addr = "[::]"; port = 443; } ];
+        example = [ { addr = "192.168.3.1"; port = 22; } { addr = "0.0.0.0"; port = 64022; } ];
+        description = ''
+          List of addresses and ports to listen on (ListenAddress directive
+          in config). If port is not specified for address sshd will listen
+          on all ports specified by `ports` option.
+          NOTE: this will override default listening on all local addresses and port 22.
+          NOTE: setting this option won't automatically enable given ports
+          in firewall configuration.
+        '';
+      };
+
+      # Certificate stuff
+      domain = mkOption {
+        type = types.str;
+        description = "Domain name for this server";
+      };
+
+      certificate = {
+        publicKeyPath = mkOption {
+          type = types.path;
+          description = "Path to the public key of the certificate, often a full chain";
+          default = "${acmeDirectory}/fullchain.pem";
+          defaultText = lib.literalExpression "(ACME directory for this domain)/fullchain.pem";
+        };
+        privateKeyPath = mkOption {
+          type = types.path;
+          description = "Path to the private key of the certificate";
+          default = "${acmeDirectory}/key.pem";
+          defaultText = lib.literalExpression "(ACME directory for this domain)/key.pem";
+        };
+      };
+
+      urlPath = mkOption {
+        type = types.str;
+        description = ''
+          An ideally "secret" (read: non trivially scrapable or guessable by a Internet scanner)
+          URL path for initiating the authentication to the server.
+
+          If this has to be top secret, please invent a `urlPathFile` to avoid
+          it falling in your Nix store and in your configuration.
+        '';
+      };
+    };
+
+    config = mkIf cfg.enable {
+      systemd.services.ssh3-server =
+      {
+        description = "SSH3 Daemon";
+        wantedBy = [ "multi-user.target" ];
+        after = [ "network.target" "acme-finished-${cfg.domain}.target" ];
+
+        serviceConfig = {
+          ExecStart = escapeSystemdExecArgs ([
+            (lib.getExe' cfg.package "ssh3-server")
+             "-cert" cfg.certificate.publicKeyPath
+             "-key" cfg.certificate.privateKeyPath
+             "-url-path" cfg.urlPath
+           ] ++ (concatLists (map ({ addr, port }: [ "-bind" "${addr}:${toString port}" ]) cfg.listenAddresses)));
+          KillMode = "process";
+          Restart = "always";
+          Type = "simple";
+        };
+      };
+    };
+  }
