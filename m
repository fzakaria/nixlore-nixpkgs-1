From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] noBrokenSymlinks: check for unreadable symlinks
Date: Tue, 25 Feb 2025 19:31:15 +0000
Message-ID: <380683.rc1970409221@nixpkgs.nixlore.dev>
In-Reply-To: <380683.patch.0354b63bf932@nixpkgs.nixlore.dev>
References: <380683@nixpkgs.nixlore.dev> <380683.patch.0354b63bf932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380683#discussion_r1970409221
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/stdenv/no-broken-symlinks.nix b/pkgs/test/stdenv/no-broken-symlinks.nix
> @@ -17,6 +17,25 @@ let
> [...]
> +    )
> +    if readlink "$out/unreadable-symlink" >/dev/null 2>&1; then
> +      nixErrorLog "symlink permissions not supported"
> +      ${optionalString failIfUnsupported
> +        # Postpone the failure until after no-broken-symlinks.sh has a chance to print its messages
> +        "postFixupHooks+=('exit 1')"
> +      }
> +    fi

Don't try to read the symlink -- the function should just produce one which is unreadable, not try to read it.
