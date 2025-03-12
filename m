From: "Rhys" <rimmington@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ups: remove Slice from UPS shutdown service
Date: Wed, 12 Mar 2025 13:10:57 +0000
Message-ID: <389216.patch.30aa6b71f239@nixpkgs.nixlore.dev>
In-Reply-To: <389216@nixpkgs.nixlore.dev>
References: <389216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389216/commits/30aa6b71f2392f188687697a00ceb151e55005a7
X-GitHub-Login: rimmington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

system-ups.slice conflicts with shutdown.target, so
ups-killpower.service is never queued at shutdown.
The slice isn't doing anything; removing it is a simple fix.
---
 nixos/modules/services/monitoring/ups.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/ups.nix b/nixos/modules/services/monitoring/ups.nix
index 28a573eeccfd..7ca9a63d95af 100644
--- a/nixos/modules/services/monitoring/ups.nix
+++ b/nixos/modules/services/monitoring/ups.nix
@@ -680,7 +680,6 @@ in
       serviceConfig = {
         Type = "oneshot";
         ExecStart = "${cfg.package}/bin/upsdrvctl shutdown";
-        Slice = "system-ups.slice";
       };
     };
 
