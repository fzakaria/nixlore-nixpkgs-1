From: "Anders Johan Jamtli" <anders@jamtli.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] nixos/qemu-vm: set security model 'none' for shared xchg directory
Date: Sat, 10 Feb 2024 17:03:53 +0000
Message-ID: <287821.patch.11dfebc306f5@nixpkgs.nixlore.dev>
In-Reply-To: <287821@nixpkgs.nixlore.dev>
References: <287821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287821/commits/11dfebc306f5bd905c79ead894cbb15366e63932
X-GitHub-Login: ajamtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Michele Guerini Rocco <rnhmjoj@users.noreply.github.com>
---
 nixos/modules/virtualisation/qemu-vm.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index db2e56c519d8..feddd0230721 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -1107,6 +1107,7 @@ in
       };
       xchg = {
         source = ''"$TMPDIR"/xchg'';
+        securityModel = "none";
         target = "/tmp/xchg";
       };
       shared = {
