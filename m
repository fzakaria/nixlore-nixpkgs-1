From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endless-sky: 0.10.12 -> 0.10.14
Date: Fri, 10 Oct 2025 08:07:19 +0000
Message-ID: <421085.rc2418852184@nixpkgs.nixlore.dev>
In-Reply-To: <421085.rc2284310216@nixpkgs.nixlore.dev>
References: <421085@nixpkgs.nixlore.dev> <421085.rc2284310216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421085#discussion_r2418852184
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/endless-sky/package.nix b/pkgs/by-name/en/endless-sky/package.nix
> @@ -33,17 +35,14 @@ stdenv.mkDerivation rec {
> [...]
>      # so it's essential that there be a trailing slash on the resources path
>      substituteInPlace source/Files.cpp \
> -      --replace '%NIXPKGS_RESOURCES_PATH%' "$out/share/games/endless-sky/"
> -  '';
> -
> -  preBuild = ''
> -    export AR="${stdenv.cc.targetPrefix}gcc-ar"
> +      --replace-fail '%NIXPKGS_RESOURCES_PATH%' "$out/share/games/endless-sky/"

Could use `placeholder out`.
