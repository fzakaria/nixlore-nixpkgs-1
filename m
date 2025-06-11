From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/readeck: add back MemoryDenyWriteExecute
Date: Wed, 11 Jun 2025 17:02:22 +0000
Message-ID: <415897.patch.d50977688fb3@nixpkgs.nixlore.dev>
In-Reply-To: <415897@nixpkgs.nixlore.dev>
References: <415897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415897/commits/d50977688fb322fec5f47131f1ab4dbc4c826045
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SQLite driver is reverted to its CGO version so this can be enabled

(cherry picked from commit 17f95268f30307f0353cf80f5d99cf78f97c5400)
---
 nixos/modules/services/web-apps/readeck.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/readeck.nix b/nixos/modules/services/web-apps/readeck.nix
index f0e7252f40bd..03ee4385e709 100644
--- a/nixos/modules/services/web-apps/readeck.nix
+++ b/nixos/modules/services/web-apps/readeck.nix
@@ -68,6 +68,7 @@ in
         ExecStart = "${lib.getExe cfg.package} serve -config ${configFile}";
         ProtectSystem = "full";
         SystemCallArchitectures = "native";
+        MemoryDenyWriteExecute = true;
         NoNewPrivileges = true;
         PrivateTmp = true;
         PrivateDevices = true;
