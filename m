From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] no-broken-symlinks: fail on links to /build
Date: Wed, 28 May 2025 21:24:47 +0000
Message-ID: <411775.rc2112781510@nixpkgs.nixlore.dev>
In-Reply-To: <411775.rc2112294578@nixpkgs.nixlore.dev>
References: <411775@nixpkgs.nixlore.dev> <411775.rc2112294578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411775#discussion_r2112781510
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/no-broken-symlinks.sh b/pkgs/build-support/setup-hooks/no-broken-symlinks.sh
> @@ -51,6 +51,11 @@ noBrokenSymlinks() {
>        symlinkTarget="$(realpath --no-symlinks --canonicalize-missing "$pathParent/$symlinkTarget")"
>      fi
>  
> +    if [[ $symlinkTarget = /build/* ]]; then

Given the above I would have said `$NIX_BUILD_TOP`, rather than the others that are sometimes replaced during build steps

That issue seems outdated, I've checked both `nix develop -f . <package>` and `nix-shell -A <package>` and in both case `$NIX_BUILD_TOP` was set, so the problem that was brought up does not seem relevant anymore?
It's also possible to have a fallback (`${NIX_BUILD_TOP:-/build}`) but given there's none in all the other derivations I've grepped I don't think we want one here

OTOH I also think it's fine to have /build here -- even if the path isn't correct, it's unlikely to be a problem -- it just won't detect potential bad links to the build directory.

Anyway, I guess a variable is slightly "better", and we can also have a fallback, so I'll update this tonight (in ~16 hours) to `if [[ $symlinkTarget = $NIX_BUILD_TOP/* ]]; then` unless someone chips in further.
