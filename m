From: "Michael Livshin" <mlivshin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] udev: substitute /usr/bin/cat in rules
Date: Fri, 03 Jan 2025 23:00:44 +0000
Message-ID: <370740.patch.cdc84fcc96b0@nixpkgs.nixlore.dev>
In-Reply-To: <370740@nixpkgs.nixlore.dev>
References: <370740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370740/commits/cdc84fcc96b0608021937393a1230242882043d5
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Used by alsa-utils 1.2.13.
---
 nixos/modules/services/hardware/udev.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
index 0d6c78cf29c4..fe08a472bbae 100644
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -66,6 +66,7 @@ let
           --replace \"/sbin/blkid \"${pkgs.util-linux}/sbin/blkid \
           --replace \"/bin/mount \"${pkgs.util-linux}/bin/mount \
           --replace /usr/bin/readlink ${pkgs.coreutils}/bin/readlink \
+          --replace /usr/bin/cat ${pkgs.coreutils}/bin/cat \
           --replace /usr/bin/basename ${pkgs.coreutils}/bin/basename 2>/dev/null
       ${lib.optionalString (initrdBin != null) ''
         substituteInPlace $i --replace '/run/current-system/systemd' "${lib.removeSuffix "/bin" initrdBin}"
