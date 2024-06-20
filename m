From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/amdgpu: change default opencl runtime
Date: Thu, 20 Jun 2024 16:58:33 +0000
Message-ID: <321297.rc1647877442@nixpkgs.nixlore.dev>
In-Reply-To: <321297.patch.213b4b255c8f@nixpkgs.nixlore.dev>
References: <321297@nixpkgs.nixlore.dev> <321297.patch.213b4b255c8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321297#discussion_r1647877442
X-GitHub-Login: Mic92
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

Do we have any independent benchmarks for this claim? https://www.phoronix.com/news/Rusticl-RadeonSI-Near
