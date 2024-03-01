From: "Niko Cantero" <97130632+nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/cosmic-greeter: init
Date: Fri, 01 Mar 2024 15:43:32 +0000
Message-ID: <292601.patch.ae063bedfd82@nixpkgs.nixlore.dev>
In-Reply-To: <292601@nixpkgs.nixlore.dev>
References: <292601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292601/commits/ae063bedfd824e7a029d564d7757cd4fc8749b2e
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../display-managers/cosmic-greeter.nix       | 68 +++++++++++++++++++
 2 files changed, 69 insertions(+)
 create mode 100644 nixos/modules/services/display-managers/cosmic-greeter.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5e7d7b203e95..c24704c0ccb4 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -546,6 +546,7 @@
   ./services/development/rstudio-server/default.nix
   ./services/development/zammad.nix
   ./services/display-managers/default.nix
+  ./services/display-managers/cosmic-greeter.nix
   ./services/display-managers/greetd.nix
   ./services/display-managers/sddm.nix
   ./services/display-managers/ly.nix
diff --git a/nixos/modules/services/display-managers/cosmic-greeter.nix b/nixos/modules/services/display-managers/cosmic-greeter.nix
new file mode 100644
index 000000000000..b7dce4fe7454
--- /dev/null
+++ b/nixos/modules/services/display-managers/cosmic-greeter.nix
@@ -0,0 +1,68 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.services.displayManager.cosmic-greeter;
+in
+{
+  meta.maintainers = with lib.maintainers; [ nyanbinary ];
+
+  options.services.displayManager.cosmic-greeter = {
+    enable = lib.mkEnableOption (lib.mdDoc "COSMIC greeter");
+  };
+
+  config = lib.mkIf cfg.enable {
+    # greetd config
+    services.greetd = {
+      enable = true;
+      settings = {
+        default_session = {
+          user = "cosmic-greeter";
+          command = ''${pkgs.coreutils}/bin/env XCURSOR_THEME="''${XCURSOR_THEME:-Pop}" systemd-cat -t cosmic-greeter ${pkgs.cosmic-comp}/bin/cosmic-comp ${pkgs.cosmic-greeter}/bin/cosmic-greeter'';
+        };
+      };
+    };
+
+    # daemon for querying background state and such
+    systemd.services.cosmic-greeter-daemon = {
+      wantedBy = [ "multi-user.target" ];
+      before = [ "greetd.service" ];
+      serviceConfig = {
+        Type = "dbus";
+        BusName = "com.system76.CosmicGreeter";
+        ExecStart = "${pkgs.cosmic-greeter}/bin/cosmic-greeter-daemon";
+        Restart = "on-failure";
+      };
+    };
+
+    # greeter user (hardcoded in cosmic-greeter)
+    systemd.tmpfiles.rules = [
+      "d '/var/lib/cosmic-greeter' - cosmic-greeter cosmic-greeter - -"
+    ];
+
+    users.users.cosmic-greeter = {
+      isSystemUser = true;
+      home = "/var/lib/cosmic-greeter";
+      group = "cosmic-greeter";
+    };
+
+    users.groups.cosmic-greeter = { };
+
+    # required features
+    hardware.${if lib.versionAtLeast lib.version "24.11" then "graphics" else "opengl"}.enable = true;
+    services.libinput.enable = true;
+
+    # required dbus services
+    services.accounts-daemon.enable = true;
+
+    # required for authentication
+    security.pam.services.cosmic-greeter = { };
+
+    # dbus definitions
+    services.dbus.packages = with pkgs; [ cosmic-greeter ];
+  };
+}
