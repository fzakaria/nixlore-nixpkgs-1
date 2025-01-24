From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] no-broken-symlinks: restrict checks to symlinks pointing inside the store
Date: Fri, 24 Jan 2025 02:01:04 +0000
Message-ID: <376261.rc1927982194@nixpkgs.nixlore.dev>
In-Reply-To: <376261.rc1927967837@nixpkgs.nixlore.dev>
References: <376261@nixpkgs.nixlore.dev> <376261.rc1927967837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376261#discussion_r1927982194
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/no-broken-symlinks.sh b/pkgs/build-support/setup-hooks/no-broken-symlinks.sh
> @@ -45,6 +45,11 @@ noBrokenSymlinks() {
>        symlinkTarget="$(realpath --no-symlinks --canonicalize-missing "$pathParent/$symlinkTarget")"
>      fi
>  
> +    if [[ $symlinkTarget != "$NIX_STORE"/* ]]; then
> +      nixInfoLog "symlink $path points outside the Nix store; ignoring"

It does not because the info level is fairly high.
