From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add no-broken-symlinks hook
Date: Wed, 22 Jan 2025 19:20:05 +0000
Message-ID: <370750.rc1925846291@nixpkgs.nixlore.dev>
In-Reply-To: <370750.rc1925329733@nixpkgs.nixlore.dev>
References: <370750@nixpkgs.nixlore.dev> <370750.rc1925329733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370750#discussion_r1925846291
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

a. thank you!
b. I'll work on that as soon as I get a chance.
c. Agreed, the other options were removed in 51b2764e9fcd4ef768de7590ce796d619ef82cd2.
