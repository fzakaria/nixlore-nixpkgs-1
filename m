From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amdgpu: init module
Date: Tue, 18 Jun 2024 04:31:37 +0000
Message-ID: <319865.rc1643753006@nixpkgs.nixlore.dev>
In-Reply-To: <319865.rc1643310777@nixpkgs.nixlore.dev>
References: <319865@nixpkgs.nixlore.dev> <319865.rc1643310777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319865#discussion_r1643753006
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/amdgpu.nix b/nixos/modules/services/hardware/amdgpu.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +    boot.initrd.kernelModules = lib.optionals cfg.initrd.enable [ "amdgpu" ];
> +
> +    hardware.opengl = lib.mkIf cfg.opencl.enable {
> +      enable = lib.mkDefault true;
> +      extraPackages = [
> +        pkgs.rocmPackages.clr
> +        pkgs.rocmPackages.clr.icd

I have no idea if `rusticl` by Mesa even works.

But sure, "rocm opencl" done.
