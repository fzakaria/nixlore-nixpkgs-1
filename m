From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Revert obsolete aarch64 musl hacks
Date: Thu, 25 Jan 2024 21:37:04 +0000
Message-ID: <283825.rc1466987484@nixpkgs.nixlore.dev>
In-Reply-To: <283825.patch.9e2a8f20390b@nixpkgs.nixlore.dev>
References: <283825@nixpkgs.nixlore.dev> <283825.patch.9e2a8f20390b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283825#discussion_r1466987484
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19740,14 +19740,7 @@ with pkgs;
> [...]
>  
> -  patchelf = if with stdenv.buildPlatform; isAarch64 && isMusl then
> -    patchelf_0_13
> -  else
> -    patchelfStable;
> -  patchelf_0_13 = callPackage ../development/tools/misc/patchelf/0.13.nix {
> -    patchelf = patchelfStable;
> -  };

Attribute is being removed without a throwing alias
