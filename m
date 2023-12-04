From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haredo: init at 1.0.5
Date: Mon, 04 Dec 2023 23:18:03 +0000
Message-ID: <269767.rc1414624736@nixpkgs.nixlore.dev>
In-Reply-To: <269767.rc1413282624@nixpkgs.nixlore.dev>
References: <269767@nixpkgs.nixlore.dev> <269767.rc1413282624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269767#discussion_r1414624736
X-GitHub-Login: pbsds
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

that way a package may introduce tests in a bump which the nixpkgs build environ by default will try to run
