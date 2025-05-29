From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] no-broken-symlinks: fail on links to /build
Date: Thu, 29 May 2025 12:46:49 +0000
Message-ID: <411775.rc2113872629@nixpkgs.nixlore.dev>
In-Reply-To: <411775.rc2112294578@nixpkgs.nixlore.dev>
References: <411775@nixpkgs.nixlore.dev> <411775.rc2112294578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411775#discussion_r2113872629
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

> The issue isn't about the variable not being set, but about it not being set to the path where the build actually happens.

Ah! Thanks for (re)explaining, I had read it too fast... Right...

> Data point: audit-tmpdir.sh uses $TMPDIR instead of hardcoding /build.

hm, I'm a bit split on this as I believe this is more likely to see stuff starting to fail with TMPDIR if someone changes it... But I guess we might as well be consistent as the idea behind this check is really identical to audit-tmpdir.sh, and it's still unlikely enough that TMPDIR is set to somewhere links might target in the output derivation, so I went with that (with a comment saying why)
Thank you for checking
