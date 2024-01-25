From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Revert obsolete aarch64 musl hacks
Date: Thu, 25 Jan 2024 23:04:28 +0000
Message-ID: <283825.rc1467055607@nixpkgs.nixlore.dev>
In-Reply-To: <283825.rc1466987484@nixpkgs.nixlore.dev>
References: <283825@nixpkgs.nixlore.dev> <283825.rc1466987484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283825#discussion_r1467055607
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

Don't bother with this if you don't want to (though I'd merge your PR if you did). But just for the future I think it would be good to have aliases for all removed attributes.
