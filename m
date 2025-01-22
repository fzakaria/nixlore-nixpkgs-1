From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: refactor nix logging functions
Date: Wed, 22 Jan 2025 17:22:01 +0000
Message-ID: <370742.rc1925697038@nixpkgs.nixlore.dev>
In-Reply-To: <370742.patch.8aa11323bb3b@nixpkgs.nixlore.dev>
References: <370742@nixpkgs.nixlore.dev> <370742.patch.8aa11323bb3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370742#discussion_r1925697038
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -56,60 +56,100 @@ getAllOutputNames() {
>      fi
>  }
>  
> +# All provided arguments are joined with a space, then prefixed by the name of the function which invoked `nixLog` (or
> +# the hook name if the caller was an implicit hook), then directed to $NIX_LOG_FD, if it's set.
> +nixLog() {

`nixLog` used to accept other arguments. I deleted it (and there was no fallout, shockingly.)

- https://github.com/NixOS/nixpkgs/pull/331560

I'm in favor of it returning.
