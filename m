From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipu6: update packages
Date: Fri, 11 Oct 2024 15:46:53 +0000
Message-ID: <347918.rc1797140583@nixpkgs.nixlore.dev>
In-Reply-To: <347918.rc1796997044@nixpkgs.nixlore.dev>
References: <347918@nixpkgs.nixlore.dev> <347918.rc1796997044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347918#discussion_r1797140583
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/webcam/ipu6.nix b/nixos/modules/hardware/video/webcam/ipu6.nix
> @@ -27,8 +27,7 @@ in
>    config = mkIf cfg.enable {
>  
>      # Module is upstream as of 6.10
> -    boot.extraModulePackages = with config.boot.kernelPackages;
> -      optional (kernelOlder "6.10") ipu6-drivers;
> +    boot.extraModulePackages = with config.boot.kernelPackages; [ ipu6-drivers ];

This brings in the following modules:

```
./lib/modules/6.11.3/updates/drivers/media/i2c/hi556.ko.xz
./lib/modules/6.11.3/updates/drivers/media/i2c/hm11b1.ko.xz
./lib/modules/6.11.3/updates/drivers/media/i2c/hm2170.ko.xz
./lib/modules/6.11.3/updates/drivers/media/i2c/hm2172.ko.xz
./lib/modules/6.11.3/updates/drivers/media/i2c/ov01a10.ko.xz
./lib/modules/6.11.3/updates/drivers/media/i2c/ov01a1s.ko.xz
./lib/modules/6.11.3/updates/drivers/media/i2c/ov02c10.ko.xz
./lib/modules/6.11.3/updates/drivers/media/i2c/ov02e10.ko.xz
./lib/modules/6.11.3/updates/drivers/media/i2c/ov05c10.ko.xz
./lib/modules/6.11.3/updates/drivers/media/i2c/ov2740.ko.xz
./lib/modules/6.11.3/updates/drivers/media/pci/intel/ipu6/psys/intel-ipu6-psys.ko.xz
```

So I guess we can update the comment to say: 

```
# Still needs various out-of-tree i2c and the `intel-ipu6-psys` kernel driver
```

?
