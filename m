From: "Flo" <max06.net@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Add passwordHash option
Date: Sun, 24 Nov 2024 14:25:48 +0000
Message-ID: <358722.patch.9a524549d645@nixpkgs.nixlore.dev>
In-Reply-To: <358722@nixpkgs.nixlore.dev>
References: <358722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358722/commits/9a524549d64566b5f45107903a922d92511763a2
X-GitHub-Login: max06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/netboot/netboot.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
index fa477a11a4f7..1706dbf455d6 100644
--- a/nixos/modules/installer/netboot/netboot.nix
+++ b/nixos/modules/installer/netboot/netboot.nix
@@ -146,9 +146,13 @@ with lib;
         # Allows using nixos-anywhere in headless environments
         for o in $(</proc/cmdline); do
           case "$o" in
-            live.nixos.passwd=*)
+            live.nixos.passwordHash=*)
               set -- $(IFS==; echo $o)
-              echo "nixos:$2" | ${pkgs.shadow}/bin/chpasswd
+              sed -i "s/nixos::/nixos:$2:/" /etc/shadow
+              ;;
+            live.nixos.password=*)
+              set -- $(IFS==; echo $o)
+              sed -i "s/nixos::/nixos:$(echo $2 | mkpasswd -m sha-512 -s):/" /etc/shadow
               ;;
           esac
         done
