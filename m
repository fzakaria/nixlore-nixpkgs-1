From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/amdgpu: change default opencl runtime
Date: Sat, 22 Jun 2024 00:35:55 +0000
Message-ID: <321297.rc1649512720@nixpkgs.nixlore.dev>
In-Reply-To: <321297.patch.213b4b255c8f@nixpkgs.nixlore.dev>
References: <321297@nixpkgs.nixlore.dev> <321297.patch.213b4b255c8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321297#discussion_r1649512720
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/amdgpu.nix b/nixos/modules/services/hardware/amdgpu.nix
> @@ -10,11 +10,27 @@ in {
> [...]
>        which is only available in the `radeon` driver
>      '';
> -    initrd.enable = lib.mkEnableOption ''
> -      loading `amdgpu` kernelModule in stage 1.
> -      Can fix lower resolution in boot screen during initramfs phase
> -    '';
> -    opencl.enable = lib.mkEnableOption ''OpenCL support using ROCM runtime library'';
> +    enable = lib.mkEnableOption "AMD GPU";

I don't see the point in this enable option. It's not at all obvious that it enables initrd and opencl. I think it'd be better to simply let users pick and choose what they like.

The existence of an enable option also implies that it's necessary to enable to have AMDGPU support which is not at all true; it merely enables some optional AMDGPU features.
