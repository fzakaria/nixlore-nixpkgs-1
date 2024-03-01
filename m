From: "nuko" <nuko@shimeji.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/komga: add systemd service hardening
Date: Fri, 01 Mar 2024 02:19:19 +0000
Message-ID: <292477.patch.b18bcf3a048f@nixpkgs.nixlore.dev>
In-Reply-To: <292477@nixpkgs.nixlore.dev>
References: <292477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292477/commits/b18bcf3a048f711bcb30857beee136c238f598fc
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/komga.nix | 27 +++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/nixos/modules/services/web-apps/komga.nix b/nixos/modules/services/web-apps/komga.nix
index 39b580818aa6..68466c125d30 100644
--- a/nixos/modules/services/web-apps/komga.nix
+++ b/nixos/modules/services/web-apps/komga.nix
@@ -87,6 +87,33 @@ in
           ExecStart = "${pkgs.komga}/bin/komga";
 
           StateDirectory = mkIf (cfg.stateDir == "/var/lib/komga") "komga";
+
+          RemoveIPC = true;
+          NoNewPrivileges = true;
+          CapabilityBoundingSet = "";
+          SystemCallFilter = [ "@system-service" ];
+          ProtectSystem = "full";
+          PrivateTmp = true;
+          ProtectProc = "invisible";
+          ProtectClock = true;
+          ProcSubset = "pid";
+          PrivateUsers = true;
+          PrivateDevices = true;
+          ProtectHostname = true;
+          ProtectKernelTunables = true;
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+            "AF_NETLINK"
+          ];
+          LockPersonality = true;
+          RestrictNamespaces = true;
+          ProtectKernelLogs = true;
+          ProtectControlGroups = true;
+          ProtectKernelModules = true;
+          SystemCallArchitectures = "native";
+          RestrictSUIDSGID = true;
+          RestrictRealtime = true;
         };
       };
     };
