From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haredo: init at 1.0.5
Date: Tue, 05 Dec 2023 23:23:58 +0000
Message-ID: <269767.rc1416395463@nixpkgs.nixlore.dev>
In-Reply-To: <269767.rc1413282624@nixpkgs.nixlore.dev>
References: <269767@nixpkgs.nixlore.dev> <269767.rc1413282624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269767#discussion_r1416395463
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/haredo/setup-hook.sh b/pkgs/by-name/ha/haredo/setup-hook.sh
> @@ -0,0 +1,68 @@
> [...]
> +                checkTargets=("${dofile%".do"}")
> +                break
> +            }
> +        done
> +    fi
> +
> +    if [[ -z "${checkTargets:-}" ]]; then
> +        printf -- 'no tests found; doing nothing\n'

I see. Your changes do make the hook more like the ones from other build frameworks like [just](https://github.com/NixOS/nixpkgs/blob/5d42b84e1b919cd2d44600db5d857d5d06e8efc9/pkgs/development/tools/just/setup-hook.sh#L52) and [ninja](https://github.com/NixOS/nixpkgs/blob/5d42b84e1b919cd2d44600db5d857d5d06e8efc9/pkgs/development/tools/build-managers/ninja/setup-hook.sh#L80).

I've left the check against `checkPhase`, so that the user may override it, even when using the `haredo`'s setup hook.
