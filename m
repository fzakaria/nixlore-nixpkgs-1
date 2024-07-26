From: "Nicolas Lenz" <nicolas@eisfunke.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/device-tree: set devicetree setting in bootspec
Date: Fri, 26 Jul 2024 15:19:19 +0000
Message-ID: <330195.patch.8ca931a0efe2@nixpkgs.nixlore.dev>
In-Reply-To: <330195@nixpkgs.nixlore.dev>
References: <330195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330195/commits/8ca931a0efe2bc835f3e7544313984bb9782b9d5
X-GitHub-Login: Eisfunke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/device-tree.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
index a29cc76ea8f9..b89cca10b6d3 100644
--- a/nixos/modules/hardware/device-tree.nix
+++ b/nixos/modules/hardware/device-tree.nix
@@ -222,5 +222,9 @@ in
     hardware.deviceTree.package = if (cfg.overlays != [])
       then pkgs.deviceTree.applyOverlays filteredDTBs (withDTBOs cfg.overlays)
       else filteredDTBs;
+
+    boot.bootspec.extensions."org.nixos.deviceTree" = mkIf (cfg.name != null) {
+      file = "${cfg.package}/${cfg.name}";
+    };
   };
 }
