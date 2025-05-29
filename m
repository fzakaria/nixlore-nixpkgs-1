From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] no-broken-symlinks: fail on links to /build
Date: Thu, 29 May 2025 06:19:00 +0000
Message-ID: <411775.rc2113288073@nixpkgs.nixlore.dev>
In-Reply-To: <411775.rc2112294578@nixpkgs.nixlore.dev>
References: <411775@nixpkgs.nixlore.dev> <411775.rc2112294578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411775#discussion_r2113288073
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/no-broken-symlinks.sh b/pkgs/build-support/setup-hooks/no-broken-symlinks.sh
> @@ -51,6 +51,11 @@ noBrokenSymlinks() {
>        symlinkTarget="$(realpath --no-symlinks --canonicalize-missing "$pathParent/$symlinkTarget")"
>      fi
>  
> +    if [[ $symlinkTarget = /build/* ]]; then

> That issue seems outdated, I've checked both `nix develop -f . <package>` and `nix-shell -A <package>` and in both case `$NIX_BUILD_TOP` was set, so the problem that was brought up does not seem relevant anymore?

The issue isn't about the variable not being set, but about it not being set to the path where the build actually  happens.

But I agree it's not that big of a deal if the check doesn't work in those cases listed in https://github.com/NixOS/nixpkgs/issues/189691. The hook just must not fail if the directory is empty/missing(?).

Data point: audit-tmpdir.sh uses $TMPDIR instead of hardcoding /build.
