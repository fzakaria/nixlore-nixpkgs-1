From: "slam-bert" <slam-bert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmg: init at 0.5.4
Date: Fri, 12 Jan 2024 23:06:09 +0000
Message-ID: <279958.rc1451005034@nixpkgs.nixlore.dev>
In-Reply-To: <279958.rc1449952359@nixpkgs.nixlore.dev>
References: <279958@nixpkgs.nixlore.dev> <279958.rc1449952359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279958#discussion_r1451005034
X-GitHub-Login: slam-bert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rm/rmg/package.nix b/pkgs/by-name/rm/rmg/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    minizip
> +    qtbase
> +    qtsvg
> +    SDL2
> +    speexdsp
> +    vulkan-headers
> +    vulkan-loader
> +    which

`mupen64plus-core` seems to have a dependency on GNU `which`. When I was testing the package using `nix-build` on my system, I couldn't build `mupen64plus-core` without `which` as a `buildInput`. I've moved it over to `nativeBuildInput`, which I think is more suitable.

EDIT: This didn't work. I'm now trying to only import GNU `which`.
