From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] intel-npu-driver: init at 1.26.0
Date: Wed, 19 Feb 2025 20:50:03 +0000
Message-ID: <382756.rc1962354928@nixpkgs.nixlore.dev>
In-Reply-To: <382756.patch.1943dbfccadc@nixpkgs.nixlore.dev>
References: <382756@nixpkgs.nixlore.dev> <382756.patch.1943dbfccadc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382756#discussion_r1962354928
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -196,6 +196,11 @@ sub pciCheck {
>          ($device eq "0x4229" || $device eq "0x4230" ||
>           $device eq "0x4222" || $device eq "0x4227");
>  
> +    push @attrs, "hardware.cpu.intel.enableNpuFirmware = true;" if

I would recommend 

```suggestion
    push @attrs, "hardware.firmware = [ pkgs.intel-npu-firmware ];" if
```
