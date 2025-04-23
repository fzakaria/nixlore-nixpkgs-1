From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: --add-flag and --append-flag arguments
Date: Wed, 23 Apr 2025 21:26:31 +0000
Message-ID: <400649.rc2056894155@nixpkgs.nixlore.dev>
In-Reply-To: <400649.rc2056756292@nixpkgs.nixlore.dev>
References: <400649@nixpkgs.nixlore.dev> <400649.rc2056756292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400649#discussion_r2056894155
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh b/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh
> @@ -147,16 +150,51 @@ makeCWrapper() {
> [...]
> +                    reenableGlob=1
> +                fi
> +                set -o noglob
> +                # shellcheck disable=SC2086
> +                flagsBefore+=($flags)
> +                if (( reenableGlob )); then
> +                    set +o noglob
> +                fi

true that would have the same whitespace splitting behavior. I didnt think to do that because I was attempting to retain existing logic so I just moved it as is. I will do that :)
