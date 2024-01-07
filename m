From: "Doosty" <blaz.prah071@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update keyd.nix
Date: Sun, 07 Jan 2024 11:40:55 +0000
Message-ID: <279348.patch.72bbd058689a@nixpkgs.nixlore.dev>
In-Reply-To: <279348@nixpkgs.nixlore.dev>
References: <279348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279348/commits/72bbd058689a85fafbc46f2a7d0470ca9e16ab95
X-GitHub-Login: Doosty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix keyd communication with its script (group and socket), add module settings and user services for keyd-application-mapper
---
 nixos/modules/services/hardware/keyd.nix | 112 +++++++++++++++--------
 1 file changed, 72 insertions(+), 40 deletions(-)

diff --git a/nixos/modules/services/hardware/keyd.nix b/nixos/modules/services/hardware/keyd.nix
index 77297401a51c..c1fce321e812 100644
--- a/nixos/modules/services/hardware/keyd.nix
+++ b/nixos/modules/services/hardware/keyd.nix
@@ -64,6 +64,8 @@ in
   options.services.keyd = {
     enable = mkEnableOption (lib.mdDoc "keyd, a key remapping daemon");
 
+    package = mkPackageOption pkgs "keyd" { example = "keyd"; };
+
     keyboards = mkOption {
       type = types.attrsOf (types.submodule keyboardOptions);
       default = { };
@@ -91,11 +93,43 @@ in
         Configuration for one or more device IDs. Corresponding files in the /etc/keyd/ directory are created according to the name of the keys (like `default` or `externalKeyboard`).
       '';
     };
+
+    application-mapping = {
+      enable = mkEnableOption (lib.mdDoc "keyd-application-mapper script, which allows for different sets of keybindings based on the application window that is currently in focus");
+      users = mkOption {
+        type = types.listOf types.str;
+        default = [];
+        description = ''
+          List of users which are allowed to run the application mapping script.
+        '';
+      };
+      settings = mkOption {
+        inherit ((pkgs.formats.ini {})) type;
+        default = {};
+        example = literalExpression ''
+          {
+            kitty = {
+              "ctrl.j" = "down";
+              capslock = "esc";
+            };
+            "firefox|youtube.com" = {
+              "alt.]" = "C-S-t";
+            };
+            "steam-app-1282100|remnant2" = {
+              f13 = "x";
+            };
+          }
+        '';
+        description = mdDoc ''
+          Per-application hotkey configuration. You can match by window class, title, or both. See <https://github.com/rvaiya/keyd/blob/master/docs/keyd-application-mapper.scdoc> for more information.
+        '';
+      };
+    };
   };
 
   config = mkIf cfg.enable {
     # Creates separate files in the `/etc/keyd/` directory for each key in the dictionary
-    environment.etc = mapAttrs'
+    environment.etc = (mapAttrs'
       (name: options:
         nameValuePair "keyd/${name}.conf" {
           text = ''
@@ -106,9 +140,21 @@ in
             ${options.extraConfig}
           '';
         })
-      cfg.keyboards;
+      cfg.keyboards)
+      // {
+        "keyd/application-mapper/app.conf" = lib.mkIf (cfg.application-mapping.settings != {}) {
+          text = ''
+            ${generators.toINI {} cfg.application-mapping.settings}
+          '';
+        };
+      };
 
     hardware.uinput.enable = lib.mkDefault true;
+    users.groups."keyd".name = "keyd";
+    environment.systemPackages = [ cfg.package ];
+    users.users = lib.genAttrs cfg.application-mapping.users (user: {
+      extraGroups = [ "keyd" ];
+    });
 
     systemd.services.keyd = {
       description = "Keyd remapping daemon";
@@ -126,10 +172,10 @@ in
       # post-2.4.2 may need to set makeFlags in the derivation:
       #
       #     makeFlags = [ "SOCKET_PATH/run/keyd/keyd.socket" ];
-      environment.KEYD_SOCKET = "/run/keyd/keyd.sock";
+      environment.KEYD_SOCKET = "/run/keyd/keyd.socket";
 
       serviceConfig = {
-        ExecStart = "${pkgs.keyd}/bin/keyd";
+        ExecStart = "${cfg.package}/bin/keyd";
         Restart = "always";
 
         # TODO investigate why it doesn't work propeprly with DynamicUser
@@ -139,44 +185,30 @@ in
           config.users.groups.input.name
           config.users.groups.uinput.name
         ];
+      };
+    };
 
-        RuntimeDirectory = "keyd";
-
-        # Hardening
-        CapabilityBoundingSet = [ "CAP_SYS_NICE" ];
-        DeviceAllow = [
-          "char-input rw"
-          "/dev/uinput rw"
-        ];
-        ProtectClock = true;
-        PrivateNetwork = true;
-        ProtectHome = true;
-        ProtectHostname = true;
-        PrivateUsers = false;
-        PrivateMounts = true;
-        PrivateTmp = true;
-        RestrictNamespaces = true;
-        ProtectKernelLogs = true;
-        ProtectKernelModules = true;
-        ProtectKernelTunables = true;
-        ProtectControlGroups = true;
-        MemoryDenyWriteExecute = true;
-        RestrictRealtime = true;
-        LockPersonality = true;
-        ProtectProc = "invisible";
-        SystemCallFilter = [
-          "nice"
-          "@system-service"
-          "~@privileged"
-        ];
-        RestrictAddressFamilies = [ "AF_UNIX" ];
-        RestrictSUIDSGID = true;
-        IPAddressDeny = [ "any" ];
-        NoNewPrivileges = true;
-        ProtectSystem = "strict";
-        ProcSubset = "pid";
-        UMask = "0077";
+    systemd.user.services.keyd-application-mapper = {
+      description = "partner script to keyd";
+      partOf = ["graphical-session.target"];
+      after = ["graphical-session.target"];
+      serviceConfig = {
+        Environment = "PATH=${cfg.package}/bin/:$PATH";
+        ExecStart = "${cfg.package}/bin/keyd-application-mapper -v";
+        Restart = "on-failure";
+        RestartSec = 1;
+        TimeoutStopSec = 10;
       };
+      wantedBy = ["graphical-session.target"];
+    };
+
+    systemd.services.keyd-config-permissions = {
+      wantedBy = [ "multi-user.target" ];
+      script = ''
+        ${pkgs.coreutils}/bin/mkdir -p /etc/keyd
+        ${pkgs.coreutils}/bin/chmod -R 775 /etc/keyd
+        ${pkgs.coreutils}/bin/chown -R root:keyd /etc/keyd
+      '';
     };
   };
 }
