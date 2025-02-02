From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] nixos/incus: add lxc hook path to service env
Date: Sun, 02 Feb 2025 10:17:50 +0000
Message-ID: <378775.patch.b12c956425ec@nixpkgs.nixlore.dev>
In-Reply-To: <378775@nixpkgs.nixlore.dev>
References: <378775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378775/commits/b12c956425ec8547e30e082d2edb9515f733684d
X-GitHub-Login: fuu0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes nvidia.runtime container passing

(cherry picked from commit 80e73d690ab2c68a0e82eb9f2cd939a2fc2a23d1)
---
 nixos/modules/virtualisation/incus.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
index 73d52c162fe6..065cd1213b9a 100644
--- a/nixos/modules/virtualisation/incus.nix
+++ b/nixos/modules/virtualisation/incus.nix
@@ -122,6 +122,7 @@ let
   environment = lib.mkMerge [
     {
       INCUS_EDK2_PATH = ovmf;
+      INCUS_LXC_HOOK = "${cfg.lxcPackage}/share/lxc/hooks";
       INCUS_LXC_TEMPLATE_CONFIG = "${pkgs.lxcfs}/share/lxc/config";
       INCUS_USBIDS_PATH = "${pkgs.hwdata}/share/hwdata/usb.ids";
       PATH = lib.mkForce serverBinPath;
