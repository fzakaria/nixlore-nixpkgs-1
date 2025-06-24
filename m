From: "Charlotte" <lotte@chir.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bcachefs-unlock: Also handle mount paths
Date: Tue, 24 Jun 2025 07:22:39 +0000
Message-ID: <419473.patch.814bbef95e68@nixpkgs.nixlore.dev>
In-Reply-To: <419473@nixpkgs.nixlore.dev>
References: <419473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419473/commits/814bbef95e68e821d58790699e4b850877e5af1f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Will Fancher <elvishjerricco@gmail.com>
---
 nixos/modules/tasks/filesystems/bcachefs.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
index 1390b87f1711..36e1fba3e711 100644
--- a/nixos/modules/tasks/filesystems/bcachefs.nix
+++ b/nixos/modules/tasks/filesystems/bcachefs.nix
@@ -97,7 +97,15 @@ let
       deviceUnit = mkDeviceUnit device;
       extractProperty =
         prop: options: (map (lib.removePrefix "${prop}=") (builtins.filter (lib.hasPrefix prop) options));
-      normalizeUnits = unit: if lib.hasPrefix "/" unit then mkDeviceUnit unit else unit;
+      mkMountUnit = path: "${utils.escapeSystemdPath path}.mount";
+      normalizeUnits =
+        unit:
+        if lib.hasPrefix "/dev/" unit then
+          mkDeviceUnit unit
+        else if lib.hasPrefix "/" unit then
+          mkMountUnit unit
+        else
+          unit;
       requiredUnits = map normalizeUnits (extractProperty "x-systemd.requires" fs.options);
       wantedUnits = map normalizeUnits (extractProperty "x-systemd.wants" fs.options);
     in
