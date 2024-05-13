From: "FlyingWombat" <FlyingWombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Mon, 13 May 2024 19:21:56 +0000
Message-ID: <279789.rc1598982027@nixpkgs.nixlore.dev>
In-Reply-To: <279789.rc1597750171@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev> <279789.rc1597750171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#discussion_r1598982027
X-GitHub-Login: FlyingWombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/display.nix b/nixos/modules/services/hardware/display.nix
> @@ -0,0 +1,235 @@
> [...]
> +        if list == [ ] then null else
> +        (pkgs.buildEnv {
> +          name = "firmware-edid";
> +          paths = list;
> +          pathsToLink = [ "/lib/firmware/edid" ];
> +          ignoreCollisions = true;
> +        }) // {
> +          compressFirmware = false;

But my archlinux partition is using a zstd compressed edid firmware file without issue. Using Archlinux vanilla kernel v6.8.9.arch1-2. So it isn't a problem with the kernel, but with Nixos kernel configuration.
```
$ cat /proc/cmdline
BOOT_IMAGE=/boot/vmlinuz-linux root=UUID=eb3729f4-547c-42a7-86b4-6020f9a31762 rw loglevel=3 quiet nowatchdog intel_iommu=on iommu=pt zswap.enabled=0 ibt=off amdgpu.ppfeaturemask=0xffffffff drm.edid_firmware=edid/g70nc_edid.bin

$ ls /usr/lib/firmware/edid/
g70nc_edid.bin.zst
```
I compressed it manually with `zstd -19 g70nc_edid.bin`
