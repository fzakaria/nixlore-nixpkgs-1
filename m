From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: only log hooks if $NIX_DEBUG >= 4
Date: Thu, 01 Aug 2024 17:35:48 +0000
Message-ID: <331560.rc1700562699@nixpkgs.nixlore.dev>
In-Reply-To: <331560.patch.d8fbb1621900@nixpkgs.nixlore.dev>
References: <331560@nixpkgs.nixlore.dev> <331560.patch.d8fbb1621900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331560#discussion_r1700562699
X-GitHub-Login: emilazy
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

```suggestion
        printf '%s\n' "$*" >&"$NIX_LOG_FD"
```

Nixkgs does this all over the place, but [`echo` is incredibly cursed](http://www.etalabs.net/sh_tricks.html), so if you’re touching this function we might as well fix `nixLog 2 -noooo!`.

This is definitely an internal interface that we can break whenever we want, right? Nothing else in‐tree uses it so hopefully nothing out‐of‐tree does either. But maybe it should fail loudly if it’s passed something that doesn’t look like a log level?

By the way `(( … ))` is also cursed; it will evaluate things like `NIX_DEBUG=1+1`. I recommend using `test` (aka the more confusing `[`).
