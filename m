From: "Michael Livshin" <mlivshin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] udev: "--replace" -> "--replace-quiet" in substitutions
Date: Fri, 03 Jan 2025 23:00:45 +0000
Message-ID: <370740.patch.b758495e5d02@nixpkgs.nixlore.dev>
In-Reply-To: <370740@nixpkgs.nixlore.dev>
References: <370740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370740/commits/b758495e5d02b0fcc3109c574b5fb68e70ba5c32
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"--replace" is deprecated, and neither vocal new alternative is
appropriate in this case.
---
 nixos/modules/services/hardware/udev.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
index fe08a472bbae..ab6c3fe46f7a 100644
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -61,15 +61,15 @@ let
       # Fix some paths in the standard udev rules.  Hacky.
       for i in $out/*.rules; do
         substituteInPlace $i \
-          --replace \"/sbin/modprobe \"${pkgs.kmod}/bin/modprobe \
-          --replace \"/sbin/mdadm \"${pkgs.mdadm}/sbin/mdadm \
-          --replace \"/sbin/blkid \"${pkgs.util-linux}/sbin/blkid \
-          --replace \"/bin/mount \"${pkgs.util-linux}/bin/mount \
-          --replace /usr/bin/readlink ${pkgs.coreutils}/bin/readlink \
-          --replace /usr/bin/cat ${pkgs.coreutils}/bin/cat \
-          --replace /usr/bin/basename ${pkgs.coreutils}/bin/basename 2>/dev/null
+          --replace-quiet \"/sbin/modprobe \"${pkgs.kmod}/bin/modprobe \
+          --replace-quiet \"/sbin/mdadm \"${pkgs.mdadm}/sbin/mdadm \
+          --replace-quiet \"/sbin/blkid \"${pkgs.util-linux}/sbin/blkid \
+          --replace-quiet \"/bin/mount \"${pkgs.util-linux}/bin/mount \
+          --replace-quiet /usr/bin/readlink ${pkgs.coreutils}/bin/readlink \
+          --replace-quiet /usr/bin/cat ${pkgs.coreutils}/bin/cat \
+          --replace-quiet /usr/bin/basename ${pkgs.coreutils}/bin/basename 2>/dev/null
       ${lib.optionalString (initrdBin != null) ''
-        substituteInPlace $i --replace '/run/current-system/systemd' "${lib.removeSuffix "/bin" initrdBin}"
+        substituteInPlace $i --replace-quiet '/run/current-system/systemd' "${lib.removeSuffix "/bin" initrdBin}"
       ''}
       done
 
