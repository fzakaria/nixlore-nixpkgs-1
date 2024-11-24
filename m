From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/fastapi-dls: init
Date: Sun, 24 Nov 2024 08:36:16 +0000
Message-ID: <358647.patch.857a9b4abf6c@nixpkgs.nixlore.dev>
In-Reply-To: <358647@nixpkgs.nixlore.dev>
References: <358647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358647/commits/857a9b4abf6c7150159cc8bed73dd1fdc59075e8
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix               |   1 +
 nixos/modules/services/misc/fastapi-dls.nix | 102 ++++++++++++++++++++
 2 files changed, 103 insertions(+)
 create mode 100644 nixos/modules/services/misc/fastapi-dls.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1d5c16bfe51c..4be944a4025c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -796,6 +796,7 @@
   ./services/misc/etesync-dav.nix
   ./services/misc/evdevremapkeys.nix
   ./services/misc/evremap.nix
+  ./services/misc/fastapi-dls.nix
   ./services/misc/felix.nix
   ./services/misc/flaresolverr.nix
   ./services/misc/forgejo.nix
diff --git a/nixos/modules/services/misc/fastapi-dls.nix b/nixos/modules/services/misc/fastapi-dls.nix
new file mode 100644
index 000000000000..64aeb4faa8c0
--- /dev/null
+++ b/nixos/modules/services/misc/fastapi-dls.nix
@@ -0,0 +1,102 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.fastapi-dls;
+  stateDir = "/var/lib/fastapi-dls";
+  dls_privkey = "${stateDir}/instance.private.pem";
+  dls_pubkey = "${stateDir}/instance.public.pem";
+  https_privkey = "${stateDir}/webserver.key";
+  https_cert = "${stateDir}/webserver.crt";
+in
+{
+  options = {
+    services.fastapi-dls = {
+      enable = lib.mkEnableOption "fastapi-dls";
+
+      package = lib.mkPackageOption pkgs "fastapi-dls" { };
+
+      listenAddress = lib.mkOption {
+        type = lib.types.str;
+        default = "127.0.0.1";
+        description = "The IP address on which `fastapi-dls` listens.";
+      };
+
+      port = lib.mkOption {
+        type = lib.types.port;
+        default = 8081;
+        description = "The port on which `fastapi-dls` listens.";
+      };
+
+      dlsAddress = lib.mkOption {
+        type = lib.types.str;
+        default = cfg.listenAddress;
+        defaultText = lib.literalExpression "config.services.fastapi-dls.listenAddress";
+        description = ''
+          The HTTPS domain name that DLS clients should connect to.
+          Useful when you put `fastapi-dls` behind a reverse proxy.
+        '';
+      };
+
+      dlsPort = lib.mkOption {
+        type = lib.types.port;
+        default = cfg.port;
+        defaultText = lib.literalExpression "config.services.fastapi-dls.port";
+        description = "The port that DLS clients should connect to.";
+      };
+
+      openFirewall = lib.mkEnableOption "opening the firewall for `fastapi-dls`";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
+
+    systemd.services.fastapi-dls = {
+      description = "fastapi-dls daemon";
+      wantedBy = [ "multi-user.target" ];
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ];
+      preStart = ''
+        if [ ! -f "${dls_privkey}" ]; then
+          ${lib.getExe pkgs.openssl} genrsa -out "${dls_privkey}" 2048
+        fi
+        if [ ! -f "${dls_pubkey}" ]; then
+          ${lib.getExe pkgs.openssl} rsa -in "${dls_privkey}" -outform PEM -pubout -out "${dls_pubkey}"
+        fi
+        if [ ! -f "${https_privkey}" ] || [ ! -f "${https_cert}" ]; then
+          ${lib.getExe pkgs.openssl} req -x509 -nodes \
+            -days 3650 -newkey rsa:2048 -subj "/CN=fastapi-dls" \
+            -keyout "${https_privkey}" -out "${https_cert}"
+        fi
+      '';
+      environment = {
+        DLS_URL = cfg.dlsAddress;
+        DLS_PORT = builtins.toString cfg.dlsPort;
+        LEASE_EXPIRE_DAYS = builtins.toString 90;
+        LEASE_RENEWAL_PERIOD = builtins.toString 0.2;
+        DATABASE = "sqlite:///${stateDir}/db.sqlite";
+        INSTANCE_KEY_RSA = dls_privkey;
+        INSTANCE_KEY_PUB = dls_pubkey;
+      };
+      script = ''
+        ${lib.getExe cfg.package} \
+          --host ${cfg.listenAddress} \
+          --port ${builtins.toString cfg.port} \
+          --ssl-keyfile ${https_privkey} \
+          --ssl-certfile ${https_cert}
+      '';
+      serviceConfig = {
+        DynamicUser = true;
+        StateDirectory = builtins.baseNameOf stateDir;
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ MakiseKurisu ];
+}
