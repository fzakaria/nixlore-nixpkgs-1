From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: refactor nix logging functions
Date: Thu, 23 Jan 2025 04:24:37 +0000
Message-ID: <370742.rc1926340618@nixpkgs.nixlore.dev>
In-Reply-To: <370742.rc1925668463@nixpkgs.nixlore.dev>
References: <370742@nixpkgs.nixlore.dev> <370742.rc1925668463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370742#discussion_r1926340618
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -56,60 +56,100 @@ getAllOutputNames() {
> [...]
> +    callerName="${hookName:?}"
> +  fi
> +  printf "%s: %s\n" "$callerName" "$*" >&"$NIX_LOG_FD"
> +}
> +
> +# Identical to nixLog, but additionally prefixed by the logLevel.
> +# NOTE: This function is only every meant to be called from the nix*Log family of functions.
> +nixLogWithLevel() {

Done in 60749f9cdc9204dbecaa7ea56ff1fa584baee566
