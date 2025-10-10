From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endless-sky: 0.10.12 -> 0.10.14
Date: Fri, 10 Oct 2025 10:42:14 +0000
Message-ID: <421085.rc2419367591@nixpkgs.nixlore.dev>
In-Reply-To: <421085.rc2284310216@nixpkgs.nixlore.dev>
References: <421085@nixpkgs.nixlore.dev> <421085.rc2284310216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421085#discussion_r2419367591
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

Ah, right. It's doing the placeholder of the `replaceVars` derivation, not the `endless-sky` derivation. Sorry, we can go back to `$out`
