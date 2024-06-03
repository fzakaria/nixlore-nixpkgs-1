From: "FlyingWombat" <FlyingWombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Mon, 03 Jun 2024 19:21:14 +0000
Message-ID: <279789.rc1624936659@nixpkgs.nixlore.dev>
In-Reply-To: <279789.rc1597750171@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev> <279789.rc1597750171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#discussion_r1624936659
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

@nazarewk  With 1ed5df1e703135d2d6814a761ce67e6e8073af30 reverted, my nixos partition loads zstd compressed edid firmware ( as of nixos-unstable commit ad57eef4ef0659193044870c731987a6df5cf56b , kernel v6.9.3).

```
$ file /run/current-system/firmware/edid/g70nc_edid.bin.zst
/run/current-system/firmware/edid/g70nc_edid.bin.zst: Zstandard compressed data (v0.8+), Dictionary ID: None
```

Note: I am not using this PR yet. Here is the relevant nixos config:
```nix
{ config, lib, pkgs, ... }:
let
  samsung-G70NC-edid = pkgs.runCommand "g70nc_edid.bin" { } ''
    mkdir -p $out/lib/firmware/edid
    cp ${./samsung_G70NC_edid_fix.bin} $out/lib/firmware/edid/g70nc_edid.bin
  '';
in {
  boot.kernelParams = [
    "intel_iommu=on" "iommu=pt"
    "zswap.enabled=0"  # because using zram
    "amdgpu.ppfeaturemask=0xffffffff"  # unlock amdgpu voltage and clock adjustments
    "ibt=off"  # for bcachefs
    "drm.edid_firmware=edid/g70nc_edid.bin"
  ];
  hardware.firmware = [
    samsung-G70NC-edid
  ];
}
```
