From: "Matthew Leach" <dev@mattleach.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boot.resumeDevice: document this needs to be specified for systemd initrd
Date: Mon, 01 Jan 2024 19:03:07 +0000
Message-ID: <278122.patch.a61bf89e9fce@nixpkgs.nixlore.dev>
In-Reply-To: <278122@nixpkgs.nixlore.dev>
References: <278122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278122/commits/a61bf89e9fce0e5488c749311db867dd14765bf1
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to several sources and my own testing, when the setting
`boot.initrd.systemd.enable = true`, hibernation doesn't work unless
this setting is set. This is even the case when suspending to a swap
device. When using a systemd stage1, the documentation for this option
is misleading as it implies that this should work.
---
 nixos/modules/system/boot/stage-1.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index e990aeea7a14..3ca8cde67ef3 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -451,7 +451,9 @@ in
       description = lib.mdDoc ''
         Device for manual resume attempt during boot. This should be used primarily
         if you want to resume from file. If left empty, the swap partitions are used.
-        Specify here the device where the file resides.
+        Specify here the device where the file resides.  If
+        `boot.initrd.systemd.enable = true`, then a device needs to be specified for
+        hibernation to work, even if a swap partition is used.
         You should also use {var}`boot.kernelParams` to specify
         `«resume_offset»`.
       '';
