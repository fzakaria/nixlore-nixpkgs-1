From: "Flo" <max06.net@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] feat: Allow setting a password on cmdline for pxe boot
Date: Sun, 24 Nov 2024 14:25:47 +0000
Message-ID: <358722.patch.65dc95e52f49@nixpkgs.nixlore.dev>
In-Reply-To: <358722@nixpkgs.nixlore.dev>
References: <358722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358722/commits/65dc95e52f4919423834efbbbbc8a94d9aefd2c4
X-GitHub-Login: max06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/netboot/netboot.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
index adcc10316fea..fa477a11a4f7 100644
--- a/nixos/modules/installer/netboot/netboot.nix
+++ b/nixos/modules/installer/netboot/netboot.nix
@@ -141,6 +141,17 @@ with lib;
         # /etc/NIXOS tag.
         touch /etc/NIXOS
         ${config.nix.package}/bin/nix-env -p /nix/var/nix/profiles/system --set /run/current-system
+
+        # Set password for user nixos if specified on cmdline
+        # Allows using nixos-anywhere in headless environments
+        for o in $(</proc/cmdline); do
+          case "$o" in
+            live.nixos.passwd=*)
+              set -- $(IFS==; echo $o)
+              echo "nixos:$2" | ${pkgs.shadow}/bin/chpasswd
+              ;;
+          esac
+        done
       '';
 
   };
