From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: --add-flag and --append-flag arguments
Date: Wed, 23 Apr 2025 19:29:00 +0000
Message-ID: <400649.rc2056756292@nixpkgs.nixlore.dev>
In-Reply-To: <400649.patch.7b9c6346ffc9@nixpkgs.nixlore.dev>
References: <400649@nixpkgs.nixlore.dev> <400649.patch.7b9c6346ffc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400649#discussion_r2056756292
X-GitHub-Login: ncfavier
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

While you're at it, please get rid of this nonsense and use `read -ra` (see https://mywiki.wooledge.org/BashFAQ/100#Splitting_a_string_into_fields).
```bash
local tmp
read -ra tmp <<< "$flags"
flagsBefore+=("${tmp[@]}")
```
