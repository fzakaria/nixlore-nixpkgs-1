From: "rodrada" <daniel.ramos.rodrig@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/pipewire: harden system service
Date: Sat, 12 Dec 2026 11:19:49 +0000
Message-ID: <601258.patch.c5d860700207@nixpkgs.nixlore.dev>
In-Reply-To: <601258@nixpkgs.nixlore.dev>
References: <601258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601258/commits/c5d8607002078a885f34510c6eef18439d8d1856
X-GitHub-Login: rodrada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212111949.VReA-QGFIo3OH230cPV9M3BXPdB7r-WtKqeTH5uILO0@z>

---
 .../services/desktops/pipewire/pipewire.nix   | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
index 951e2e4a29c9..d6433dbcb82d 100644
--- a/nixos/modules/services/desktops/pipewire/pipewire.nix
+++ b/nixos/modules/services/desktops/pipewire/pipewire.nix
@@ -108,6 +108,35 @@ let
     LV2_PATH = "${lv2Plugins}/lib/lv2";
     LADSPA_PATH = "${ladspaPlugins}/lib/ladspa";
   };
+
+  serviceHardeningOpts = {
+    # Upstream service sets `AmbientCapabilities=CAP_SYS_NICE`
+    CapabilityBoundingSet = [ "CAP_SYS_NICE" ];
+    PrivateTmp = true;
+    ProtectClock = true;
+    ProtectControlGroups = true;
+    ProtectHome = true;
+    ProtectHostname = true;
+    ProtectKernelLogs = true;
+    ProtectKernelModules = true;
+    ProtectKernelTunables = true;
+    ProtectSystem = "strict";
+    ReadWritePaths = [ "-/var/lib/pipewire" ];
+    RestrictAddressFamilies = [
+      "AF_BLUETOOTH"
+      "AF_NETLINK"
+      "AF_UNIX"
+    ]
+    # Since IP isolation is very important for hardening, we require the user
+    # to explicitly enable Internet connectivity or override `RestrictAddressFamilies`.
+    ++ optionals cfg.raopOpenFirewall [
+      "AF_INET"
+      "AF_INET6"
+    ];
+    RestrictNamespaces = true;
+    RestrictSUIDSGID = true;
+    UMask = "0007";
+  };
 in
 {
   meta.teams = [ teams.freedesktop ];
@@ -411,6 +440,7 @@ in
     systemd.user.services.pipewire.enable = !cfg.systemWide;
 
     systemd.services.pipewire.environment = mkIf cfg.systemWide pluginsEnv;
+    systemd.services.pipewire.serviceConfig = mkIf cfg.systemWide serviceHardeningOpts;
     systemd.user.services.pipewire.environment = mkIf (!cfg.systemWide) pluginsEnv;
     systemd.user.services.filter-chain.environment = pluginsEnv;
 
@@ -420,6 +450,10 @@ in
     systemd.user.services.pipewire-pulse.enable = cfg.pulse.enable && !cfg.systemWide;
     systemd.user.sockets.pipewire-pulse.enable = cfg.pulse.enable && !cfg.systemWide;
 
+    systemd.services.pipewire-pulse.serviceConfig = mkIf (
+      cfg.pulse.enable && cfg.systemWide
+    ) serviceHardeningOpts;
+
     systemd.sockets.pipewire.wantedBy = mkIf cfg.socketActivation [ "sockets.target" ];
     systemd.sockets.pipewire-pulse.wantedBy = mkIf cfg.socketActivation [ "sockets.target" ];
     systemd.user.sockets.pipewire.wantedBy = mkIf cfg.socketActivation [ "sockets.target" ];
