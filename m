From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: only log hooks if $NIX_DEBUG >= 4
Date: Tue, 06 Aug 2024 08:08:01 +0000
Message-ID: <331560.rc1705098513@nixpkgs.nixlore.dev>
In-Reply-To: <331560.patch.d8fbb1621900@nixpkgs.nixlore.dev>
References: <331560@nixpkgs.nixlore.dev> <331560.patch.d8fbb1621900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331560#discussion_r1705098513
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -12,7 +12,15 @@ fi
>  
>  shopt -s inherit_errexit
>  
> -if (( "${NIX_DEBUG:-0}" >= 6 )); then
> +# $NIX_DEBUG must be a documented integer level, if set, so we can use it safely as an integer.
> +# See the `Verbosity` enum in the Nix source for these levels.
> +if ! [[ -z ${NIX_DEBUG-} || $NIX_DEBUG == [0-7] ]]; then
> +    printf 'The `NIX_DEBUG` environment variable has an unexpected value: %s\n' "${NIX_DEBUG}"

I think it’s OK to use `echo` in this case since we know that the argument will not be interpreted as a flag.
```suggestion
    echo "The `NIX_DEBUG` environment variable has an unexpected value: ${NIX_DEBUG@Q}"
```

Note: `${parameter@Q}` quotes the string, similar to `printf %q`. See https://www.gnu.org/software/bash/manual/html_node/Shell-Parameter-Expansion.html
