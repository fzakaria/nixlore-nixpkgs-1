From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{libcomps,libdnf,libmodulemd}: remove overrideAttrs
Date: Mon, 30 Jun 2025 12:24:31 +0000
Message-ID: <421212.rc2174951386@nixpkgs.nixlore.dev>
In-Reply-To: <421212.rc2174905886@nixpkgs.nixlore.dev>
References: <421212@nixpkgs.nixlore.dev> <421212.rc2174905886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421212#discussion_r2174951386
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmodulemd/package.nix b/pkgs/by-name/li/libmodulemd/package.nix
> @@ -72,23 +76,28 @@ stdenv.mkDerivation rec {
> [...]
> +  # Python overrides depend our own typelibs and other packages
> +  postFixup = lib.optionalString withPython ''
>      mkdir -p "$py/nix-support"
>      echo "$out ${python3.pkgs.pygobject3} ${python3.pkgs.six}" > "$py/nix-support/propagated-build-inputs"
>    '';
>  
>    meta = with lib; {
> +    broken = withPython && !python3.isPy3k;

Ah wait nvm pypy3 is. I guess this can be removed then, oops
