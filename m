From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages.cudnn_9_3: init at 9.3.0.75
Date: Thu, 08 Aug 2024 10:10:00 +0000
Message-ID: <331942.rc1709137050@nixpkgs.nixlore.dev>
In-Reply-To: <331942.patch.028f81c304e7@nixpkgs.nixlore.dev>
References: <331942@nixpkgs.nixlore.dev> <331942.patch.028f81c304e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331942#discussion_r1709137050
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
> @@ -17,7 +17,7 @@
>  }:
>  
>  let
> -  inherit (cudaPackages) cudnn cutensor nccl;
> +  inherit (cudaPackages) cudnn_8_9 cutensor nccl;

I'd say the "officially supported" way to do this is to spawn a new `cudaPackages = prev.cudaPackages.overrideScope (cu-fin: _: { cudnn = cu-fin.cudnn_8_9; })` and pass that to `cupy`, but we can try and keep this as is for now
