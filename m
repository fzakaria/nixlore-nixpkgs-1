From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haredo: init at 1.0.5
Date: Sat, 02 Dec 2023 18:02:52 +0000
Message-ID: <269767.rc1412847731@nixpkgs.nixlore.dev>
In-Reply-To: <269767.rc1411481602@nixpkgs.nixlore.dev>
References: <269767@nixpkgs.nixlore.dev> <269767.rc1411481602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269767#discussion_r1412847731
X-GitHub-Login: SuperSandro2000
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

> But I can see your point that this is an error. It occurs when:

python3Packages has this for legacy reasons and it isn't the biggest hit we ever did. Explicitly saying there are not tests is usually better.

> Perhaps redirecting its output to `stderr` like so:

It only gets written to the log nix captures, not sure if there is any difference, I don't think so.
