From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryfs: 0.11.4 -> 1.0.1
Date: Sun, 12 Jan 2025 19:49:57 +0000
Message-ID: <372862.rc1912524511@nixpkgs.nixlore.dev>
In-Reply-To: <372862.patch.e7f45b05ba86@nixpkgs.nixlore.dev>
References: <372862@nixpkgs.nixlore.dev> <372862.patch.e7f45b05ba86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372862#discussion_r1912524511
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryfs/package.nix b/pkgs/by-name/cr/cryfs/package.nix
> @@ -64,13 +63,11 @@ stdenv.mkDerivation rec {
> [...]
> -  #nativeCheckInputs = [ gtest ];
> -
>    cmakeFlags = [
>      "-DDEPENDENCY_CONFIG='../cmake-utils/DependenciesFromLocalSystem.cmake'"
>      "-DCRYFS_UPDATE_CHECKS:BOOL=FALSE"
>      "-DBoost_USE_STATIC_LIBS:BOOL=FALSE" # this option is case sensitive
> -    "-DBUILD_TESTING:BOOL=${if doCheck then "TRUE" else "FALSE"}"
> +    "-DBUILD_TESTING:BOOL=${if finalAttrs.doCheck then "TRUE" else "FALSE"}"

I think this can be written a lot more cleanly with the `lib.cmake*` function family.
