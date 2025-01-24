From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] no-broken-symlinks: restrict checks to symlinks pointing inside the store
Date: Fri, 24 Jan 2025 01:40:03 +0000
Message-ID: <376261.rc1927967837@nixpkgs.nixlore.dev>
In-Reply-To: <376261.patch.b2416f448507@nixpkgs.nixlore.dev>
References: <376261@nixpkgs.nixlore.dev> <376261.patch.b2416f448507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376261#discussion_r1927967837
X-GitHub-Login: emilazy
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

Does this print by default? Might be noisy if so. Probably fine though.
