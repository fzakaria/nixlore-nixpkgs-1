From: "rodrada" <daniel.ramos.rodrig@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/wireplumber: harden system service
Date: Sat, 12 Dec 2026 11:19:50 +0000
Message-ID: <601258.patch.a31830aa533d@nixpkgs.nixlore.dev>
In-Reply-To: <601258@nixpkgs.nixlore.dev>
References: <601258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601258/commits/a31830aa533dca3982681e5f637e076ff7e9aaeb
X-GitHub-Login: rodrada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212111950.-Gf_R3L69OokPKVQQ86q2UHj18iwP8gouC-bQjKAaBg@z>

---
 .../desktops/pipewire/wireplumber.nix         | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/nixos/modules/services/desktops/pipewire/wireplumber.nix b/nixos/modules/services/desktops/pipewire/wireplumber.nix
index 376cc483e8c6..1b8cfb1b3709 100644
--- a/nixos/modules/services/desktops/pipewire/wireplumber.nix
+++ b/nixos/modules/services/desktops/pipewire/wireplumber.nix
@@ -51,6 +51,29 @@ let
         relativePath
       ]) value
     ) scripts;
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
+    ];
+    RestrictNamespaces = true;
+    RestrictSUIDSGID = true;
+    UMask = "0007";
+  };
 in
 {
   meta.maintainers = [ maintainers.k900 ];
@@ -331,6 +354,7 @@ in
           DBUS_SESSION_BUS_ADDRESS = "unix:path=/run/dbus/system_bus_socket";
         }
       );
+      systemd.services.wireplumber.serviceConfig = mkIf pwCfg.systemWide serviceHardeningOpts;
 
       systemd.user.services.wireplumber.environment = mkIf (!pwCfg.systemWide) pluginsEnv;
     };
