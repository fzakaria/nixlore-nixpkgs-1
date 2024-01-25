From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Revert obsolete aarch64 musl hacks
Date: Thu, 25 Jan 2024 23:07:51 +0000
Message-ID: <283825.rc1467059415@nixpkgs.nixlore.dev>
In-Reply-To: <283825.rc1466987484@nixpkgs.nixlore.dev>
References: <283825@nixpkgs.nixlore.dev> <283825.rc1466987484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283825#discussion_r1467059415
X-GitHub-Login: alyssais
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

> And we should assume that any part of the API ends up getting used. Even if we don't hear from them, there likely is some user (or more) out there getting annoyed over attributes randomly disappearing.

We change little-used APIs all the time.  There's no way it's possible to maintain our ability to iterate if we have to keep every reachable attribute working and unchanging for a two-cycle deprecation period.
