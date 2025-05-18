From: "Ezri Zhu" <me@ezrizhu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/efingerd: init module
Date: Sun, 18 May 2025 09:57:01 +0000
Message-ID: <408311.patch.03b4e08a82c9@nixpkgs.nixlore.dev>
In-Reply-To: <408311@nixpkgs.nixlore.dev>
References: <408311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408311/commits/03b4e08a82c92a3683643e246cce81b49601be99
X-GitHub-Login: ezrizhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/efingerd.nix  | 78 +++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 nixos/modules/services/networking/efingerd.nix

diff --git a/nixos/modules/services/networking/efingerd.nix b/nixos/modules/services/networking/efingerd.nix
new file mode 100644
index 000000000000..49a8083898d9
--- /dev/null
+++ b/nixos/modules/services/networking/efingerd.nix
@@ -0,0 +1,78 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+with lib;
+
+let
+  cfg = config.services.efingerd;
+in
+{
+  options.services.efingerd = {
+    enable = mkEnableOption "efingerd finger daemon via xinetd";
+
+    package = mkOption {
+      type = types.package;
+      default = pkgs.efingerd;
+      defaultText = "pkgs.efingerd";
+      description = "The efingerd package to use.";
+    };
+
+    user = mkOption {
+      type = types.str;
+      description = "User to run efingerd as (required).";
+    };
+
+    connectionTimeout = mkOption {
+      type = types.nullOr types.int;
+      default = null;
+      example = 25;
+      description = "Time in seconds to keep connection. If null, default behavior is used.";
+    };
+
+    noLookupAddresses = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Do not lookup addresses, use IP numbers instead.";
+    };
+
+    useIdentService = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Use ident service to query the name of the fingerer.";
+    };
+
+    hideFullNames = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Do not display users' full names.";
+    };
+
+    ignoreUserFiles = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Ignore user-specific .efingerd file.";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    services.xinetd = {
+      enable = true;
+      services = singleton {
+        name = "finger";
+        user = cfg.user;
+        server = "${cfg.package}/sbin/efingerd";
+        serverArgs = concatStringsSep " " (
+          (optional (cfg.connectionTimeout != null) "-t ${toString cfg.connectionTimeout}")
+          ++ (optional cfg.noLookupAddresses "-n")
+          ++ (optional cfg.useIdentService "-i")
+          ++ (optional cfg.hideFullNames "-f")
+          ++ (optional cfg.ignoreUserFiles "-u")
+        );
+      };
+    };
+  };
+}
