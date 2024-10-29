From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: download browsers for darwin
Date: Tue, 29 Oct 2024 15:55:55 +0000
Message-ID: <349469.rc1821115892@nixpkgs.nixlore.dev>
In-Reply-To: <349469.patch.95854100383e@nixpkgs.nixlore.dev>
References: <349469@nixpkgs.nixlore.dev> <349469.patch.95854100383e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349469#discussion_r1821115892
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/update.sh b/pkgs/development/python-modules/playwright/update.sh
> @@ -30,18 +30,38 @@ replace_sha() {
> [...]
> +        elif [ "$name" = "firefox" ]; then
> +            stripRoot="true"
> +            suffix="ubuntu-22.04"
> +        else
> +            suffix="ubuntu-22.04"
> +        fi
> +    fi
> +    arm64_suffix="$suffix-arm64"

nit: might have introduced this myself, not sure - but now that i notice: the variable name could use the same convention as system, so aarch64
```suggestion
    aarch64_suffix="$suffix-arm64"
```
