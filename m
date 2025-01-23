From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: refactor nix logging functions
Date: Thu, 23 Jan 2025 05:59:00 +0000
Message-ID: <370742.rc1926408594@nixpkgs.nixlore.dev>
In-Reply-To: <370742.rc1925697038@nixpkgs.nixlore.dev>
References: <370742@nixpkgs.nixlore.dev> <370742.rc1925697038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370742#discussion_r1926408594
X-GitHub-Login: ConnorBaker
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

I didn't see other arguments accepted by `nixLog` prior to that PR; as it is implemented currently it accepts an arbitrary number of arguments but passes them as a single string to `printf`. I also wanted to avoid configurability and argument parsing.
