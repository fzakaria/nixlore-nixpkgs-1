From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: Fix upstream issue with shared memory backing file creation
Date: Mon, 03 Feb 2025 09:53:25 +0000
Message-ID: <378844.rc1939093226@nixpkgs.nixlore.dev>
In-Reply-To: <378844.rc1938524423@nixpkgs.nixlore.dev>
References: <378844@nixpkgs.nixlore.dev> <378844.rc1938524423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378844#discussion_r1939093226
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
> @@ -47,6 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
>      sha256 = "sha256-vUGD/LxDR3wlR5m0Kd8abldsBC50otL4s31Tey/5gVc=";
>    };
>  
> +  patches = [ ./open-mpi_issue12784.patch ];

The upstream issue description does seem severe to me now when I looked at it, but I'll let @mhpierre voice their opinion too. I'll only note another small downside to including upstream patches like this: @r-ryantm won't be able to automatically decide to delete the `patches` attribute and hence it will not open a PR to update the package when time is due.

It might be that by the time we'd finish discussing this, upstream will release a new patch version!
