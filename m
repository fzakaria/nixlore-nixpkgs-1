From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: only log hooks if $NIX_DEBUG >= 4
Date: Mon, 05 Aug 2024 22:12:23 +0000
Message-ID: <331560.rc1704678282@nixpkgs.nixlore.dev>
In-Reply-To: <331560.patch.d8fbb1621900@nixpkgs.nixlore.dev>
References: <331560@nixpkgs.nixlore.dev> <331560.patch.d8fbb1621900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331560#discussion_r1704678282
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -12,7 +12,11 @@ fi
>  
>  shopt -s inherit_errexit
>  
> -if (( "${NIX_DEBUG:-0}" >= 6 )); then
> +# $NIX_DEBUG must be a documented integer level, if set, so we can use it safely as an integer.
> +# See the `Verbosity` enum in the Nix source for these levels.
> +[[ -z ${NIX_DEBUG-} || $NIX_DEBUG == [0-7] ]]

Can we `echo` and `exit` in this case (similar to Bash version check above)? Otherwise `setup.sh` would fail without any message.
