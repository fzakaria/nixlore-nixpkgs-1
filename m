From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: only log hooks if $NIX_DEBUG >= 4
Date: Thu, 01 Aug 2024 18:58:17 +0000
Message-ID: <331560.rc1700678742@nixpkgs.nixlore.dev>
In-Reply-To: <331560.rc1700562699@nixpkgs.nixlore.dev>
References: <331560@nixpkgs.nixlore.dev> <331560.rc1700562699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331560#discussion_r1700678742
X-GitHub-Login: philiptaron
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

Thanks. I've updated the review based on this feedback.
