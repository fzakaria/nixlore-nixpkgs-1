From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/modules: cosmic-greeter: init
Date: Sun, 29 Dec 2024 13:07:41 +0000
Message-ID: <369113.patch.7e6351ffdbdd@nixpkgs.nixlore.dev>
In-Reply-To: <369113@nixpkgs.nixlore.dev>
References: <369113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369113/commits/7e6351ffdbdd46b33b525967a67d5970b39a3101
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../display-managers/cosmic-greeter.nix       | 49 +++++++++++++++++++
 2 files changed, 50 insertions(+)
 create mode 100644 nixos/modules/services/display-managers/cosmic-greeter.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 92e8db5ee8e1..521728bef0b3 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -564,6 +564,7 @@
   ./services/development/rstudio-server/default.nix
   ./services/development/zammad.nix
   ./services/display-managers/default.nix
+  ./services/display-managers/cosmic-greeter.nix
   ./services/display-managers/greetd.nix
   ./services/display-managers/sddm.nix
   ./services/display-managers/ly.nix
diff --git a/nixos/modules/services/display-managers/cosmic-greeter.nix b/nixos/modules/services/display-managers/cosmic-greeter.nix
new file mode 100644
index 000000000000..d67a02840bcb
--- /dev/null
+++ b/nixos/modules/services/display-managers/cosmic-greeter.nix
@@ -0,0 +1,49 @@
+{ config, lib, pkgs, ... }:
+
+{
+  meta.maintainers = with lib.maintainers; [
+    thefossguy
+  ];
+
+  options.services.displayManager.cosmic-greeter.enable = lib.mkEnableOption "COSMIC greeter";
+
+  config = lib.mkIf config.services.displayManager.cosmic-greeter.enable {
+    services.greetd = {
+      enable = lib.mkDefault true;
+      settings = {
+        default_session = {
+          user = "cosmic-greeter";
+          command = ''${lib.getExe' pkgs.coreutils "env"} XCURSOR_THEME="''${XCURSOR_THEME:-Pop}" systemd-cat -t cosmic-greeter ${lib.getExe pkgs.cosmic-comp} ${lib.getExe pkgs.cosmic-greeter}'';
+        };
+      };
+    };
+
+    # Daemon for querying background state and such
+    systemd.services.cosmic-greeter-daemon = {
+      wantedBy = [ "multi-user.target" ];
+      before = [ "greetd.service" ];
+      serviceConfig = {
+        Type = "dbus";
+        BusName = "com.system76.CosmicGreeter";
+        ExecStart = lib.getExe' pkgs.cosmic-greeter "cosmic-greeter-daemon";
+        Restart = "on-failure";
+      };
+    };
+
+    # The greeter user is hardcoded in `cosmic-greeter`
+    users.groups.cosmic-greeter = { };
+    users.users.cosmic-greeter = {
+      description = "COSMIC login greeter user";
+      isSystemUser = true;
+      home = "/var/lib/cosmic-greeter";
+      createHome = true;
+      group = "cosmic-greeter";
+    };
+
+    hardware.graphics.enable = true;
+    security.pam.services.cosmic-greeter = { };
+    services.accounts-daemon.enable = true;
+    services.dbus.packages = with pkgs; [ cosmic-greeter ];
+    services.libinput.enable = true;
+  };
+}
