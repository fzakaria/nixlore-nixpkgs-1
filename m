From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add buildDubPackage and dub-to-nix for building dub based packages
Date: Fri, 29 Mar 2024 14:43:24 +0000
Message-ID: <299618.rc1544586638@nixpkgs.nixlore.dev>
In-Reply-To: <299618.rc1544454301@nixpkgs.nixlore.dev>
References: <299618@nixpkgs.nixlore.dev> <299618.rc1544454301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299618#discussion_r1544586638
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7577,6 +7577,9 @@ with pkgs;
>  
>    dub = callPackage ../development/tools/build-managers/dub { };
>  
> +  inherit (callPackage ../build-support/dlang/dub-support.nix { })
> +    buildDubPackage dub-to-nix makeDubDep;

The original choice for the name was because this was based off of `nuget-to-nix`, and I forgot to check whether other locker scritps used `-to-` or `2`.
The second reason is that after creating this helper, I found out about the existing `dub2nix` repository, which is an IFD based non-shell application which also does something similar to this. I kept the name as `dub-to-nix` to make the two things distinct.
Though, I am not opposed to changing the name.
