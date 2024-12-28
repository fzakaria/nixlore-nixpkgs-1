From: "Yethal" <26117918+Yethal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: add taildrive support
Date: Sat, 28 Dec 2024 16:52:41 +0000
Message-ID: <368860.patch.8e09b3bdca4e@nixpkgs.nixlore.dev>
In-Reply-To: <368860@nixpkgs.nixlore.dev>
References: <368860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368860/commits/8e09b3bdca4edfc527311e53bdc819b7c8f4d1ff
X-GitHub-Login: Yethal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/tailscale.nix | 213 ++++++++++--------
 1 file changed, 116 insertions(+), 97 deletions(-)

diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
index 0b6e110d2caa..9724f8bf10e6 100644
--- a/nixos/modules/services/networking/tailscale.nix
+++ b/nixos/modules/services/networking/tailscale.nix
@@ -138,113 +138,132 @@ in
       default = [ ];
       example = [ "--no-logs-no-support" ];
     };
+
+    drives = mkOption {
+      description = "Shares to create via Taildrive feature";
+      default = { };
+      type = types.attrsOf (
+        types.submodule {
+          options = {
+            path = mkOption {
+              description = "Directory to share";
+              type = types.path;
+              example = /home/user;
+            };
+            user = mkOption {
+              description = "The user to create the share as";
+              type = types.nullOr types.str;
+              default = null;
+            };
+          };
+        }
+      );
+    };
   };
 
   config = mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ]; # for the CLI
     systemd.packages = [ cfg.package ];
-    systemd.services.tailscaled = {
-      after = lib.mkIf (config.networking.networkmanager.enable) [ "NetworkManager-wait-online.service" ];
-      wantedBy = [ "multi-user.target" ];
-      path = [
-        (builtins.dirOf config.security.wrapperDir) # for `su` to use taildrive with correct access rights
-        pkgs.procps # for collecting running services (opt-in feature)
-        pkgs.getent # for `getent` to look up user shells
-        pkgs.kmod # required to pass tailscale's v6nat check
-      ]
-      ++ lib.optional config.networking.resolvconf.enable config.networking.resolvconf.package;
-      serviceConfig.Environment = [
-        "PORT=${toString cfg.port}"
-        ''"FLAGS=--tun ${lib.escapeShellArg cfg.interfaceName} ${lib.concatStringsSep " " cfg.extraDaemonFlags}"''
-      ]
-      ++ (lib.optionals (cfg.permitCertUid != null) [
-        "TS_PERMIT_CERT_UID=${cfg.permitCertUid}"
-      ])
-      ++ (lib.optionals (cfg.disableTaildrop) [
-        "TS_DISABLE_TAILDROP=true"
-      ])
-      ++ (lib.optionals (cfg.disableUpstreamLogging) [
-        "TS_NO_LOGS_NO_SUPPORT=true"
-      ]);
-      # Restart tailscaled with a single `systemctl restart` at the
-      # end of activation, rather than a `stop` followed by a later
-      # `start`. Activation over Tailscale can hang for tens of
-      # seconds in the stop+start setup, if the activation script has
-      # a significant delay between the stop and start phases
-      # (e.g. script blocked on another unit with a slow shutdown).
-      #
-      # Tailscale is aware of the correctness tradeoff involved, and
-      # already makes its upstream systemd unit robust against unit
-      # version mismatches on restart for compatibility with other
-      # linux distros.
-      stopIfChanged = false;
-    };
-
-    systemd.services.tailscaled-autoconnect = mkIf (cfg.authKeyFile != null) {
-      after = [ "tailscaled.service" ];
-      wants = [ "tailscaled.service" ];
-      wantedBy = [ "multi-user.target" ];
-      serviceConfig = {
-        Type = "notify";
+    systemd.services = {
+      tailscaled = {
+        after = lib.mkIf (config.networking.networkmanager.enable) [ "NetworkManager-wait-online.service" ];
+        wantedBy = [ "multi-user.target" ];
+        path = [
+          (builtins.dirOf config.security.wrapperDir) # for `su` to use taildrive with correct access rights
+          pkgs.procps # for collecting running services (opt-in feature)
+          pkgs.getent # for `getent` to look up user shells
+          pkgs.kmod # required to pass tailscale's v6nat check
+        ]
+        ++ lib.optional config.networking.resolvconf.enable config.networking.resolvconf.package;
+        serviceConfig.Environment = [
+          "PORT=${toString cfg.port}"
+          ''"FLAGS=--tun ${lib.escapeShellArg cfg.interfaceName} ${lib.concatStringsSep " " cfg.extraDaemonFlags}"''
+        ]
+        ++ (lib.optionals (cfg.permitCertUid != null) [
+          "TS_PERMIT_CERT_UID=${cfg.permitCertUid}"
+        ])
+        ++ (lib.optionals (cfg.disableTaildrop) [
+          "TS_DISABLE_TAILDROP=true"
+        ])
+        ++ (lib.optionals (cfg.disableUpstreamLogging) [
+          "TS_NO_LOGS_NO_SUPPORT=true"
+        ]);
+        # Restart tailscaled with a single `systemctl restart` at the
+        # end of activation, rather than a `stop` followed by a later
+        # `start`. Activation over Tailscale can hang for tens of
+        # seconds in the stop+start setup, if the activation script has
+        # a significant delay between the stop and start phases
+        # (e.g. script blocked on another unit with a slow shutdown).
+        #
+        # Tailscale is aware of the correctness tradeoff involved, and
+        # already makes its upstream systemd unit robust against unit
+        # version mismatches on restart for compatibility with other
+        # linux distros.
+        stopIfChanged = false;
       };
-      path = [
-        cfg.package
-        pkgs.jq
-      ];
-      enableStrictShellChecks = true;
-      script =
-        let
-          paramToString = v: if (builtins.isBool v) then (lib.boolToString v) else (toString v);
-          params = lib.pipe cfg.authKeyParameters [
-            (lib.filterAttrs (_: v: v != null))
-            (lib.mapAttrsToList (k: v: "${k}=${paramToString v}"))
-            (builtins.concatStringsSep "&")
-            (params: if params != "" then "?${params}" else "")
-          ];
-        in
-        # bash
-        ''
-          getState() {
-            tailscale status --json --peers=false | jq -r '.BackendState'
-          }
 
-          lastState=""
-          while state="$(getState)"; do
-            if [[ "$state" != "$lastState" ]]; then
-              # https://github.com/tailscale/tailscale/blob/v1.72.1/ipn/backend.go#L24-L32
-              case "$state" in
-                NeedsLogin)
-                  echo "Server needs authentication, sending auth key"
-                  tailscale up --auth-key "$(cat ${cfg.authKeyFile})${params}" ${escapeShellArgs cfg.extraUpFlags}
-                  ;;
-                Running)
-                  echo "Tailscale is running"
-                  systemd-notify --ready
-                  exit 0
-                  ;;
-                *)
-                  echo "Waiting for Tailscale State = Running or systemd timeout"
-                  ;;
-              esac
+      tailscaled-autoconnect = mkIf (cfg.authKeyFile != null) {
+        after = [ "tailscaled.service" ];
+        wants = [ "tailscaled.service" ];
+        wantedBy = [ "multi-user.target" ];
+        serviceConfig = {
+          Type = "oneshot";
+        };
+        # https://github.com/tailscale/tailscale/blob/v1.72.1/ipn/backend.go#L24-L32
+        script =
+          let
+            statusCommand = "${lib.getExe cfg.package} status --json --peers=false | ${lib.getExe pkgs.jq} -r '.BackendState'";
+            paramToString = v: if (builtins.isBool v) then (lib.boolToString v) else (toString v);
+            params = lib.pipe cfg.authKeyParameters [
+              (lib.filterAttrs (_: v: v != null))
+              (lib.mapAttrsToList (k: v: "${k}=${paramToString v}"))
+              (builtins.concatStringsSep "&")
+              (params: if params != "" then "?${params}" else "")
+            ];
+          in
+          ''
+            while [[ "$(${statusCommand})" == "NoState" ]]; do
+              sleep 0.5
+            done
+            status=$(${statusCommand})
+            if [[ "$status" == "NeedsLogin" || "$status" == "NeedsMachineAuth" ]]; then
+              ${lib.getExe cfg.package} up --auth-key "$(cat ${cfg.authKeyFile})${params}" ${escapeShellArgs cfg.extraUpFlags}
             fi
-            echo "State = $state"
-            lastState="$state"
-            sleep .5
-          done
+          '';
+      };
+      tailscaled-set = mkIf (cfg.extraSetFlags != [ ]) {
+        after = [ "tailscaled.service" ];
+        wants = [ "tailscaled.service" ];
+        wantedBy = [ "multi-user.target" ];
+        serviceConfig = {
+          Type = "oneshot";
+        };
+        script = ''
+          ${lib.getExe cfg.package} set ${escapeShellArgs cfg.extraSetFlags}
         '';
-    };
-
-    systemd.services.tailscaled-set = mkIf (cfg.extraSetFlags != [ ]) {
-      after = [ "tailscaled.service" ];
-      wants = [ "tailscaled.service" ];
-      wantedBy = [ "multi-user.target" ];
-      serviceConfig = {
-        Type = "oneshot";
       };
-      script = ''
-        ${lib.getExe cfg.package} set ${escapeShellArgs cfg.extraSetFlags}
-      '';
-    };
+    }
+    // (lib.attrsets.mapAttrs' (
+      n: v:
+      lib.attrsets.nameValuePair "taildrive-${n}" {
+        after = [ "tailscaled.service" ];
+        wants = [ "tailscaled.service" ];
+        wantedBy = [ "multi-user.target" ];
+        serviceConfig = {
+          Type = "oneshot";
+          RemainAfterExit = true;
+          ExecStart = ''
+            ${lib.getExe cfg.package} drive share ${escapeShellArg n} ${escapeShellArg v.path}
+          '';
+          ExecPostStop = ''
+            ${lib.getExe cfg.package} drive unshare ${escapeShellArg n}
+          '';
+        }
+        // lib.optionalAttrs (v.user != null) {
+          User = v.user;
+        };
+      }
+    ) cfg.drives);
 
     boot.kernel.sysctl = mkIf (cfg.useRoutingFeatures == "server" || cfg.useRoutingFeatures == "both") {
       "net.ipv4.conf.all.forwarding" = mkOverride 97 true;
