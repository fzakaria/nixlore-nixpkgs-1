From: "Preston Hunt" <me@prestonhunt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/initrd-network: run DHCP in background
Date: Fri, 26 Apr 2024 19:01:37 +0000
Message-ID: <307035.patch.fc54f3f7dc3d@nixpkgs.nixlore.dev>
In-Reply-To: <307035@nixpkgs.nixlore.dev>
References: <307035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307035/commits/fc54f3f7dc3d460003dd8755a2b33e11ecf57ae0
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/initrd-network.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/initrd-network.nix b/nixos/modules/system/boot/initrd-network.nix
index 179297619367..ea2d5e3ea7ff 100644
--- a/nixos/modules/system/boot/initrd-network.nix
+++ b/nixos/modules/system/boot/initrd-network.nix
@@ -152,7 +152,8 @@ in
           # Acquire DHCP leases.
           for iface in ${dhcpIfShellExpr}; do
             echo "acquiring IP address via DHCP on $iface..."
-            udhcpc --quit --now -i $iface -O staticroutes --script ${udhcpcScript} ${udhcpcArgs}
+            # run DHCP in the background until it acquires an address
+            udhcpc --quit -i $iface -O staticroutes --script ${udhcpcScript} ${udhcpcArgs} &
           done
         ''
 
