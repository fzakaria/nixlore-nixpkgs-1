From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haredo: init at 1.0.5
Date: Fri, 01 Dec 2023 10:10:57 +0000
Message-ID: <269767.rc1411885866@nixpkgs.nixlore.dev>
In-Reply-To: <269767.rc1411481602@nixpkgs.nixlore.dev>
References: <269767@nixpkgs.nixlore.dev> <269767.rc1411481602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269767#discussion_r1411885866
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/haredo/setup-hook.sh b/pkgs/by-name/ha/haredo/setup-hook.sh
> @@ -0,0 +1,59 @@
> [...]
> +                checkTargets=("${dofile%".do"}")
> +                break
> +            }
> +        done
> +    fi
> +
> +    if [[ -z "${checkTargets:-}" ]]; then
> +        printf -- 'no check targets found for haredo\n'

I've based this on [`just`'s hook](https://github.com/NixOS/nixpkgs/blob/3771eeacc933d214af98474db7c4dcf15607ead5/pkgs/development/tools/just/setup-hook.sh#L21). Albeit their warning message is different:

> echo "no test target found in just, doing nothing"

But I can see your point that this is an error. It occurs when:

1. the user enables the hook's `checkPhase` --- `useHaredoCheck = true;` and did not pass a custom `checkPhase`;
2. no `haredoCheckTargets` was provided nor the hook was able to found a `check.do` or `test.do` file.

So, the user wanted to run the tests, but there's no way of doing so.

By treating this like an error, is there anything to add besides an `exit 1` after the `printf`? Perhaps redirecting its output to `stderr` like so:

```bash
printf -- 'no check targets found for haredo\n' 1>&2
```
