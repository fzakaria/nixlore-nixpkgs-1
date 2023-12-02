From: "nyanotech" <nyanotechnology@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/miniflux: add systemd options from upstream
Date: Sat, 02 Dec 2023 07:19:07 +0000
Message-ID: <271605.patch.28cd44a09cf6@nixpkgs.nixlore.dev>
In-Reply-To: <271605@nixpkgs.nixlore.dev>
References: <271605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271605/commits/28cd44a09cf6f12ed6848a9bf5110f005b290284
X-GitHub-Login: nyanotech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a few systemd service options from upstream's example unit file.
---
 nixos/modules/services/web-apps/miniflux.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
index 5c8c93c13c43..7df2d86838ab 100644
--- a/nixos/modules/services/web-apps/miniflux.nix
+++ b/nixos/modules/services/web-apps/miniflux.nix
@@ -94,15 +94,23 @@ in
         ExecStart = "${cfg.package}/bin/miniflux";
         User = "miniflux";
         DynamicUser = true;
+        Restart = "always";
+        RestartSec = 5;
         RuntimeDirectory = "miniflux";
         RuntimeDirectoryMode = "0700";
+        Type = "notify";
+        WatchdogSec = "60s";
+        WatchdogSignal = "SIGKILL";
         EnvironmentFile = cfg.adminCredentialsFile;
         # Hardening
+        AmbientCapabilities = "CAP_NET_BIND_SERVICE";
         CapabilityBoundingSet = [ "" ];
         DeviceAllow = [ "" ];
         LockPersonality = true;
         MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
         PrivateDevices = true;
+        PrivateTmp = true;
         PrivateUsers = true;
         ProcSubset = "pid";
         ProtectClock = true;
@@ -113,6 +121,7 @@ in
         ProtectKernelModules = true;
         ProtectKernelTunables = true;
         ProtectProc = "invisible";
+        ProtectSystem = "strict";
         RestrictAddressFamilies = [ "AF_INET" "AF_INET6" "AF_UNIX" ];
         RestrictNamespaces = true;
         RestrictRealtime = true;
