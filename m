From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos/redlib: use upstream systemd service file
Date: Tue, 01 Oct 2024 14:47:07 +0000
Message-ID: <345715.patch.4e6df6f865bf@nixpkgs.nixlore.dev>
In-Reply-To: <345715@nixpkgs.nixlore.dev>
References: <345715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345715/commits/4e6df6f865bf4b1b6fd94bfdcdb3e0b1a828d5a2
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/redlib.nix | 42 ++++----------------------
 pkgs/by-name/re/redlib/package.nix     |  6 ++++
 2 files changed, 12 insertions(+), 36 deletions(-)

diff --git a/nixos/modules/services/misc/redlib.nix b/nixos/modules/services/misc/redlib.nix
index efdea9128aba..177214b9ec05 100644
--- a/nixos/modules/services/misc/redlib.nix
+++ b/nixos/modules/services/misc/redlib.nix
@@ -89,50 +89,20 @@ in
   };
 
   config = mkIf cfg.enable {
+    systemd.packages = [ cfg.package ];
     systemd.services.redlib = {
-      description = "Private front-end for Reddit";
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ];
+      wantedBy = [ "default.target" ];
       environment = mapAttrs (_: v: if isBool v then boolToString' v else toString v) cfg.settings;
       serviceConfig = {
-        DynamicUser = true;
-        ExecStart = "${lib.getExe cfg.package} ${args}";
+        ExecStart = [
+          ""
+          "${lib.getExe cfg.package} ${args}"
+        ];
         AmbientCapabilities = lib.mkIf (cfg.port < 1024) [ "CAP_NET_BIND_SERVICE" ];
-        Restart = "on-failure";
-        RestartSec = "2s";
-
-        # Hardening
         CapabilityBoundingSet = if (cfg.port < 1024) then [ "CAP_NET_BIND_SERVICE" ] else [ "" ];
-        DeviceAllow = [ "" ];
-        LockPersonality = true;
-        MemoryDenyWriteExecute = true;
-        PrivateDevices = true;
         # A private user cannot have process capabilities on the host's user
         # namespace and thus CAP_NET_BIND_SERVICE has no effect.
         PrivateUsers = (cfg.port >= 1024);
-        ProcSubset = "pid";
-        ProtectClock = true;
-        ProtectControlGroups = true;
-        ProtectHome = true;
-        ProtectHostname = true;
-        ProtectKernelLogs = true;
-        ProtectKernelModules = true;
-        ProtectKernelTunables = true;
-        ProtectProc = "invisible";
-        RestrictAddressFamilies = [
-          "AF_INET"
-          "AF_INET6"
-        ];
-        RestrictNamespaces = true;
-        RestrictRealtime = true;
-        RestrictSUIDSGID = true;
-        SystemCallArchitectures = "native";
-        SystemCallFilter = [
-          "@system-service"
-          "~@privileged"
-          "~@resources"
-        ];
-        UMask = "0077";
       };
     };
 
diff --git a/pkgs/by-name/re/redlib/package.nix b/pkgs/by-name/re/redlib/package.nix
index 33d1a786b4ea..4eb49d21d966 100644
--- a/pkgs/by-name/re/redlib/package.nix
+++ b/pkgs/by-name/re/redlib/package.nix
@@ -24,6 +24,12 @@ rustPlatform.buildRustPackage rec {
     darwin.apple_sdk.frameworks.Security
   ];
 
+  postInstall = ''
+    install -Dm644 contrib/redlib.service $out/lib/systemd/system/redlib.service
+    sed -i "s#/usr/bin/redlib#$out/bin/redlib#" $out/lib/systemd/system/redlib.service
+    sed -i "/EnvironmentFile/d" $out/lib/systemd/system/redlib.service
+  '';
+
   checkFlags = [
     # All these test try to connect to Reddit.
     # utils.rs
