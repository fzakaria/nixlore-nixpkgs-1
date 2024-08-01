From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: only log hooks if $NIX_DEBUG >= 4
Date: Thu, 01 Aug 2024 20:39:52 +0000
Message-ID: <331560.rc1700815456@nixpkgs.nixlore.dev>
In-Reply-To: <331560.rc1700562699@nixpkgs.nixlore.dev>
References: <331560@nixpkgs.nixlore.dev> <331560.rc1700562699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331560#discussion_r1700815456
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -47,12 +47,21 @@ getAllOutputNames() {
> [...]
>      fi
> -    echo "$@" >&"$NIX_LOG_FD"
> +
> +    local level="$1"
> +    shift
> +
> +    if (( "${NIX_DEBUG:-0}" >= "$level" )); then
> +        echo "$@" >&"$NIX_LOG_FD"

>By the way `(( … ))` is also cursed; it will evaluate things like `NIX_DEBUG=1+1`. I recommend using test (aka the more confusing `[`).

I think we should instead assert early on that `NIX_DEBUG` cannot be any other undocumented value (see https://nixos.org/manual/nixpkgs/stable/#var-stdenv-NIX_DEBUG), i.e.
```
[[ -z ${NIX_DEBUG-} || $NIX_DEBUG == [0-7] ]]
```

That is, `NIX_DEBUG` **must** be a documented integer level and we should be able to use it safely as an integer.
