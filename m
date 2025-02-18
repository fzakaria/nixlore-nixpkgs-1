From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/openfortivpn: init
Date: Tue, 18 Feb 2025 15:55:50 +0000
Message-ID: <383138.patch.0c5305cf2643@nixpkgs.nixlore.dev>
In-Reply-To: <383138@nixpkgs.nixlore.dev>
References: <383138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383138/commits/0c5305cf2643fede04075f3906cf46fb817a5333
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/openfortivpn.nix      | 113 ++++++++++++++++++
 1 file changed, 113 insertions(+)
 create mode 100644 nixos/modules/services/networking/openfortivpn.nix

diff --git a/nixos/modules/services/networking/openfortivpn.nix b/nixos/modules/services/networking/openfortivpn.nix
new file mode 100644
index 000000000000..c81fc2ca65e3
--- /dev/null
+++ b/nixos/modules/services/networking/openfortivpn.nix
@@ -0,0 +1,113 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.openfortivpn;
+
+  settingsType =
+    with lib.types;
+    attrsOf (oneOf [
+      bool
+      int
+      str
+      (listOf str)
+    ]);
+
+  formatValue =
+    v:
+    if lib.isBool v then
+      if v then "1" else "0"
+    else if lib.isList v then
+      lib.concatStringsSep "\n" (map (x: "${v} = ${x}") v)
+    else
+      toString v;
+
+  configContent = lib.concatStringsSep "\n" (
+    lib.mapAttrsToList (k: v: "${k} = ${formatValue v}") cfg.settings
+  );
+
+  configFile = pkgs.writeText "openfortivpn.cfg" configContent;
+
+in
+{
+  options = {
+    services.openfortivpn = {
+      enable = lib.mkEnableOption "OpenFortiVPN client";
+
+      package = lib.mkPackageOption pkgs "openfortivpn" { };
+
+      settings = lib.mkOption {
+        type = settingsType;
+        default = { };
+        description = lib.mdDoc ''
+          OpenFortiVPN configuration options.
+          The 'host', 'port', and at least one 'trusted-cert' are mandatory.
+
+          For a full list of options, see `man openfortivpn(1)`.
+        '';
+        example = lib.literalExpression ''
+          {
+            host = "vpn.example.com";
+            port = 443;
+            username = "user";
+            trusted-cert = [
+              "42c1e812b8657f89c777cf2f450ce930917791959c65ff2c6931c7f3075143cf"
+              "othercertificatedigest6631bf..."
+            ];
+            set-dns = false;
+            pppd-use-peerdns = false;
+            persistent = 60;
+          }
+        '';
+      };
+
+      extraOptions = lib.mkOption {
+        type = with lib.types; listOf str;
+        default = [ ];
+        description = lib.mdDoc ''
+          Additional command line options to pass to openfortivpn.
+        '';
+        example = [
+          "--no-ftm-push"
+          "--cipher-list=AES256-GCM-SHA384"
+        ];
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.settings ? host;
+        message = "OpenFortiVPN requires a host to be configured in services.openfortivpn.settings.host";
+      }
+      {
+        assertion = cfg.settings ? "trusted-cert";
+        message = "OpenFortiVPN requires at least one trusted certificate in services.openfortivpn.settings.trusted-cert";
+      }
+    ];
+
+    environment.systemPackages = [ cfg.package ];
+
+    systemd.services.openfortivpn = {
+      description = "OpenFortiVPN Client";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      serviceConfig = {
+        ExecStart = lib.concatStringsSep " " (
+          [
+            "${lib.getExe cfg.package}"
+            "-c ${configFile}"
+          ]
+          ++ cfg.extraOptions
+        );
+        Restart = "on-failure";
+      };
+    };
+  };
+}
