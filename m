From: "pseudocc" <pseudocc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] intel-npu-driver: init at 1.26.0
Date: Mon, 17 Feb 2025 07:14:02 +0000
Message-ID: <382756.rc1957723140@nixpkgs.nixlore.dev>
In-Reply-To: <382756.patch.1943dbfccadc@nixpkgs.nixlore.dev>
References: <382756@nixpkgs.nixlore.dev> <382756.patch.1943dbfccadc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382756#discussion_r1957723140
X-GitHub-Login: pseudocc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -196,6 +196,11 @@ sub pciCheck {
>          ($device eq "0x4229" || $device eq "0x4230" ||
>           $device eq "0x4222" || $device eq "0x4227");
>  
> +    push @attrs, "hardware.cpu.intel.enableNpuFirmware = true;" if
> +        $vendor eq "0x8086" &&
> +        ($device eq "0x7d1d" || $device eq "0xad1d" ||
> +         $device eq "0x643e" || $device eq "0xb03e");

PCI ID are copied from the [intel_vpu linux driver module](https://github.com/torvalds/linux/blob/0ad2507d5d93f39619fc42372c347d6006b64319/drivers/accel/ivpu/ivpu_drv.h#L25).
