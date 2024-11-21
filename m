From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/luksroot: make it harder to accidentially break cryptsetup
Date: Thu, 21 Nov 2024 17:39:24 +0000
Message-ID: <357950.patch.6a2ae59456b6@nixpkgs.nixlore.dev>
In-Reply-To: <357950@nixpkgs.nixlore.dev>
References: <357950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357950/commits/6a2ae59456b6f45546de66c1c97eb159b35b892b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b861831405b0799cd74e8f74a61c91368a228477)
---
 nixos/modules/system/boot/luksroot.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index 70b455871b4b..c1a5e9c3877d 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -1094,6 +1094,7 @@ in
 
     };
     # We do this because we need the udev rules from the package
+    services.lvm.enable = true;
     boot.initrd.services.lvm.enable = true;
 
     boot.initrd.preFailCommands = mkIf (!config.boot.initrd.systemd.enable) postCommands;
