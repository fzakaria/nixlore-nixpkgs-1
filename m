From: "Anders Johan Jamtli" <anders@jamtli.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] nixos/qemu-vm: added security model for shared host nix store
Date: Sat, 10 Feb 2024 17:03:50 +0000
Message-ID: <287821.patch.a77095a2af04@nixpkgs.nixlore.dev>
In-Reply-To: <287821@nixpkgs.nixlore.dev>
References: <287821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287821/commits/a77095a2af0475ed1d4584995eb0ac130bdeabab
X-GitHub-Login: ajamtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting security model for shared host nix store to 'none'.
Using the default 'mapped-xattr' model results in a kernel panic when
running the VM.
---
 nixos/modules/virtualisation/qemu-vm.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 5c41d1f6a6a8..f839676c24dd 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -1120,6 +1120,7 @@ in
       nix-store = mkIf cfg.mountHostNixStore {
         source = builtins.storeDir;
         target = "/nix/store";
+        securityModel = "none";
       };
       xchg = {
         source = ''"$TMPDIR"/xchg'';
