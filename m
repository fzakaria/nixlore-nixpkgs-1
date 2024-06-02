From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bcachefs: skip loading key if we already have it
Date: Sun, 02 Jun 2024 18:49:23 +0000
Message-ID: <316695.c2143984073@nixpkgs.nixlore.dev>
In-Reply-To: <316695@nixpkgs.nixlore.dev>
References: <316695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316695#issuecomment-2143984073
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Identified the problem, [changing the fstab](https://github.com/JohnRTitor/nix-conf/commit/70df9aa2825839c9c6af0411af859152d9fa6979) to use `/dev/disk/by-uuid/UUID` format successfully lets systemd-initrd mount a bcachefs partition.

```patch
diff --git a/default-host/hardware-configuration.nix b/default-host/hardware-configuration.nix
index 0305bb69..ce093690 100644
--- a/default-host/hardware-configuration.nix
+++ b/default-host/hardware-configuration.nix
@@ -18,7 +18,7 @@
   boot.extraModulePackages = [];
 
   fileSystems."/" = {
-    device = "UUID=7594aea3-de1f-466c-8420-3c7e4997fb34";
+    device = "/dev/disk/by-uuid/7594aea3-de1f-466c-8420-3c7e4997fb34";
     fsType = "bcachefs";
   };
```

This might not be related to this particular PR, but I hope affected bcachefs users will find this fix helpful.
