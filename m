From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haredo: init at 1.0.5
Date: Mon, 04 Dec 2023 01:29:21 +0000
Message-ID: <269767.rc1413282624@nixpkgs.nixlore.dev>
In-Reply-To: <269767.patch.68fee72c5201@nixpkgs.nixlore.dev>
References: <269767@nixpkgs.nixlore.dev> <269767.patch.68fee72c5201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269767#discussion_r1413282624
X-GitHub-Login: SuperSandro2000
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

```suggestion
        printf -- 'no tests found; doing nothing\n'
        exit 1
```
I am a bit undecided about this but I think this would be a good setting to avoid silently no longer executing checks and no one notices it.
