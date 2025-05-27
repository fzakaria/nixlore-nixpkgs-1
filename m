From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/readeck: add back MemoryDenyWriteExecute
Date: Tue, 27 May 2025 10:51:12 +0000
Message-ID: <411362.patch.17f95268f303@nixpkgs.nixlore.dev>
In-Reply-To: <411362@nixpkgs.nixlore.dev>
References: <411362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411362/commits/17f95268f30307f0353cf80f5d99cf78f97c5400
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SQLite driver is reverted to its CGO version so this can be enabled
---
 nixos/modules/services/web-apps/readeck.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/readeck.nix b/nixos/modules/services/web-apps/readeck.nix
index 0e5b68fc5faa..4c2c921b5a7c 100644
--- a/nixos/modules/services/web-apps/readeck.nix
+++ b/nixos/modules/services/web-apps/readeck.nix
@@ -69,6 +69,7 @@ in
         ExecStart = "${lib.getExe cfg.package} serve -config ${configFile}";
         ProtectSystem = "full";
         SystemCallArchitectures = "native";
+        MemoryDenyWriteExecute = true;
         NoNewPrivileges = true;
         PrivateTmp = true;
         PrivateDevices = true;
