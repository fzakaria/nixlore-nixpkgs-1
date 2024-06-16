From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amdgpu: init module
Date: Sun, 16 Jun 2024 15:19:27 +0000
Message-ID: <319865.rc1641903969@nixpkgs.nixlore.dev>
In-Reply-To: <319865.patch.6a0b6a6b74a7@nixpkgs.nixlore.dev>
References: <319865@nixpkgs.nixlore.dev> <319865.patch.6a0b6a6b74a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319865#discussion_r1641903969
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/amdgpu.nix b/nixos/modules/services/hardware/amdgpu.nix
> @@ -0,0 +1,45 @@
> [...]
> +      Note: this removes support for analog video output graphics cards,
> +      which is only available in `radeonsi` driver
> +    '';
> +    initrd.enable = lib.mkEnableOption ''
> +      loading `amdgpu` kernelModule in stage 1.
> +      Can fix lower resolution in boot screen during initramfs phase
> +    '';
> +    rocm.enable = lib.mkEnableOption ''ROCm/OpenCL support'';

```suggestion
    opencl.enable = lib.mkEnableOption ''OpenCL support'';
```
