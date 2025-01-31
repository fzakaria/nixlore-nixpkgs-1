From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_xanmod_latest: Does not track latest version of xanmod kernel
Date: Fri, 31 Jan 2025 00:30:21 +0000
Message-ID: <378159.c2626016241@nixpkgs.nixlore.dev>
In-Reply-To: <378159@nixpkgs.nixlore.dev>
References: <378159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378159#issuecomment-2626016241
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > its only the same because 6.12 just so happened to be the newest lts kernel, both lts and main will lag behind eventually
> 
> `linuxPackages_xanmod_stable` and `linuxPackages_xanmod_latest` both track main, not lts. lts is tracked by `linuxPackages_xanmod`. This has been the case for a while.
> 
> [nixpkgs/pkgs/top-level/linux-kernels.nix](https://github.com/NixOS/nixpkgs/blob/9d3ae807ebd2981d593cddd0080856873139aa40/pkgs/top-level/linux-kernels.nix#L250-L270)
> 
> Lines 250 to 270 in [9d3ae80](/NixOS/nixpkgs/commit/9d3ae807ebd2981d593cddd0080856873139aa40)
> 
>  linux_xanmod = xanmodKernels { 
>    variant = "lts"; 
>    kernelPatches = [ 
>      kernelPatches.bridge_stp_helper 
>      kernelPatches.request_key_helper 
>    ]; 
>  }; 
>  linux_xanmod_stable = xanmodKernels { 
>    variant = "main"; 
>    kernelPatches = [ 
>      kernelPatches.bridge_stp_helper 
>      kernelPatches.request_key_helper 
>    ]; 
>  }; 
>  linux_xanmod_latest = xanmodKernels { 
>    variant = "main"; 
>    kernelPatches = [ 
>      kernelPatches.bridge_stp_helper 
>      kernelPatches.request_key_helper 
>    ]; 
>  };

that's left over from dropping edge long ago, we can't really drop those immediately without causing breakage (and doing `throw` wasn't really a great idea from me)

we can't just swap those versions too cause it would give some people a surprise
