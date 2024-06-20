From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/amdgpu: change default opencl runtime
Date: Thu, 20 Jun 2024 17:03:53 +0000
Message-ID: <321297.rc1647883212@nixpkgs.nixlore.dev>
In-Reply-To: <321297.rc1647877442@nixpkgs.nixlore.dev>
References: <321297@nixpkgs.nixlore.dev> <321297.rc1647877442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321297#discussion_r1647883212
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/amdgpu.nix b/nixos/modules/services/hardware/amdgpu.nix
> @@ -30,10 +41,7 @@ in {
>  
>      hardware.opengl = lib.mkIf cfg.opencl.enable {
>        enable = lib.mkDefault true;
> -      extraPackages = [
> -        pkgs.rocmPackages.clr
> -        pkgs.rocmPackages.clr.icd
> -      ];
> +      extraPackages = [ pkgs.mesa.opencl ];

I can do some quick tests to confirm faster, it's definitely better because ROCm is
- really shitty code overall (source: I've read it)
- comically large
- only officially supports RDNA3 on consumer SKUs (but also CDNA, and some RDNA2 and some Vega on server ones, but not RDNA1, and not all Vega, ARE YOU SEEING THE PROBLEM HERE)
