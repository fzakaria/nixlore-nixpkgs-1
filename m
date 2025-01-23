From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: refactor nix logging functions
Date: Thu, 23 Jan 2025 04:24:48 +0000
Message-ID: <370742.rc1926340781@nixpkgs.nixlore.dev>
In-Reply-To: <370742.rc1925676179@nixpkgs.nixlore.dev>
References: <370742@nixpkgs.nixlore.dev> <370742.rc1925676179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370742#discussion_r1926340781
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
> +  # Return a value explicitly instead of the implicit return of the last command (result of the test).
> +  [[ -z ${NIX_LOG_FD-} ]] && return 0

Done in 8aa11323bb3b50e0cafba21511fd8d91158cffb3
