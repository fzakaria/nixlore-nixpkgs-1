From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Revert obsolete aarch64 musl hacks
Date: Thu, 25 Jan 2024 23:03:45 +0000
Message-ID: <283825.rc1467055171@nixpkgs.nixlore.dev>
In-Reply-To: <283825.rc1466987484@nixpkgs.nixlore.dev>
References: <283825@nixpkgs.nixlore.dev> <283825.rc1466987484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283825#discussion_r1467055171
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

While the API surface of Nixpkgs isn't explicitly declared somewhere yet, it's pretty much accepted that top-level attributes are effectively part of that. It's also not declared explicitly what stability guarantees Nixpkgs gives about such an API, but I think it's also fairly accepted that attributes should continue existing, that's why we have aliases.

Ideally I'd favor a deprecation message for one release, but in the absence of that we should at least have throwing aliases. Just removing attributes entirely is a bit too much.

And we should assume that any part of the API ends up getting used. Even if we don't hear from them, there likely is some user (or more) out there getting annoyed over attributes randomly disappearing. We can improve those users experience by being more diligent with aliases, I think we should go for that :)
