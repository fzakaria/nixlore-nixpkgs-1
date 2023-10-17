From: "Jacek Galowicz" <jacek@galowicz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos-run-vm: Increase ulimit on macOS
Date: Tue, 17 Oct 2023 19:06:07 +0000
Message-ID: <261694.patch.83665f199e5e@nixpkgs.nixlore.dev>
In-Reply-To: <261694@nixpkgs.nixlore.dev>
References: <261694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261694/commits/83665f199e5ea8ca8f0649b4fcabc95935adb63e
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/qemu-vm.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index e0004df6f6b2..d6afccc7fcee 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -208,6 +208,10 @@ let
         idx=$((idx + 1))
       '')}
 
+      ${lib.optionalString (hostPkgs.stdenv.hostPlatform.isDarwin && !config.virtualisation.useNixStoreImage) ''
+        ulimit -n 12288
+      ''}
+
       # Start QEMU.
       exec ${qemu-common.qemuBinary qemu} \
           -name ${config.system.name} \
