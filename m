From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add no-broken-symlinks hook
Date: Thu, 23 Jan 2025 00:07:25 +0000
Message-ID: <370750.rc1926145706@nixpkgs.nixlore.dev>
In-Reply-To: <370750.rc1925329733@nixpkgs.nixlore.dev>
References: <370750@nixpkgs.nixlore.dev> <370750.rc1925329733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370750#discussion_r1926145706
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/no-broken-symlinks.sh b/pkgs/build-support/setup-hooks/no-broken-symlinks.sh
> @@ -0,0 +1,93 @@
> [...]
> +      symlinkTarget="$pathParent/$symlinkTarget"
> +
> +      # Check to make sure the interpolated target doesn't escape the store path of `output`.
> +      # If it does, Nix probably won't be able to resolve or track dependencies.
> +      if [[ $symlinkTarget != "$output" && $symlinkTarget != "$output"/* ]]; then
> +        nixErrorLog "symlink $path points to target $symlinkTarget, which escapes the current store path $output"
> +        exit 1
> +      fi

I removed this check in 34539b291caac26d1c4f944682f54ea0affd37cf, reason being that it's valid for store paths to refer to other store paths across outputs (e.g. symlinks to a `lib` output).
