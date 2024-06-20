From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/amdgpu: change default opencl runtime
Date: Thu, 20 Jun 2024 17:11:29 +0000
Message-ID: <321297.rc1647892848@nixpkgs.nixlore.dev>
In-Reply-To: <321297.patch.213b4b255c8f@nixpkgs.nixlore.dev>
References: <321297@nixpkgs.nixlore.dev> <321297.patch.213b4b255c8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321297#discussion_r1647892848
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/amdgpu.nix b/nixos/modules/services/hardware/amdgpu.nix
> @@ -10,11 +10,27 @@ in {
> [...]
> +        Enable loading `amdgpu` kernelModule in stage 1.
> +        Can fix lower resolution in boot screen during initramfs phase
> +      '';
> +      type = lib.types.bool;
> +      default = cfg.enable;
> +      defaultText = "hardware.amdgpu.enable";
> +    };
> +    opencl.enable = lib.mkOption {

If we allow `runtime` to be null, than we don't need an enable option here.
