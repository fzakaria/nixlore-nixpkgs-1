From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-23.11] stdenv: substituteStream: deprecate --replace in favor of --replace-{fail,warn,quiet}
Date: Wed, 28 Feb 2024 22:57:29 +0000
Message-ID: <292069.rc1506774968@nixpkgs.nixlore.dev>
In-Reply-To: <292069.patch.1160998253d8@nixpkgs.nixlore.dev>
References: <292069@nixpkgs.nixlore.dev> <292069.patch.1160998253d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292069#discussion_r1506774968
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -815,15 +815,27 @@ fi
> [...]
>          case "$1" in
>              --replace)
> +                # deprecated 2023-11-22
> +                # this will either get removed, or switch to the behaviour of --replace-fail in the future
> +                if ! "$_substituteStream_has_warned_replace_deprecation"; then
> +                    echo "substituteStream(): WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. ($description)" >&2
> +                    _substituteStream_has_warned_replace_deprecation=true
> +                fi

Warning about this deprecation on 23.11 version, where the behavior was technically not deprecated at release, i believe is unsound.
