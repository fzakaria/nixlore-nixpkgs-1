From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: fix+pin optional dependencies
Date: Mon, 13 May 2024 13:15:51 +0000
Message-ID: <311160.rc1598460320@nixpkgs.nixlore.dev>
In-Reply-To: <311160.patch.a96557c29a94@nixpkgs.nixlore.dev>
References: <311160@nixpkgs.nixlore.dev> <311160.patch.a96557c29a94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311160#discussion_r1598460320
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/esphome/default.nix b/pkgs/tools/misc/esphome/default.nix
> @@ -37,10 +37,17 @@ python.pkgs.buildPythonApplication rec {
> [...]
>      # drop coverage testing
>      sed -i '/--cov/d' pytest.ini
> +
> +    # ensure component dependencies are available
> +    cat requirements_optional.txt >> requirements.txt
> +    # relax strict runtime version check
> +    substituteInPlace esphome/components/font/__init__.py \
> +      --replace-fail "10.2.0" "$pillowVersion"

```suggestion
      --replace-fail "10.2.0" "${python.pkgs.pillow.version}"
```
