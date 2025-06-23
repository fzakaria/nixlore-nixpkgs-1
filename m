From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] amdgpu: add kernelModule.patches option
Date: Mon, 23 Jun 2025 09:34:55 +0000
Message-ID: <321663.rc2161159110@nixpkgs.nixlore.dev>
In-Reply-To: <321663.patch.49ad61abf3f7@nixpkgs.nixlore.dev>
References: <321663@nixpkgs.nixlore.dev> <321663.patch.49ad61abf3f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321663#discussion_r2161159110
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/amdgpu.nix b/nixos/modules/services/hardware/amdgpu.nix
> @@ -39,10 +34,25 @@ in
>        };
>      };
>  
> +    kernelModule = {
> +      inInitrd = lib.mkEnableOption ''

I don't feel like `kernelModule.inInitrd` is a good name for this option. But I also don't have a better idea than just going back to `initrd.enable`
