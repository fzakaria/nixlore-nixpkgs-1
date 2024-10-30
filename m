From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.nicegui: init at 2.5.0
Date: Wed, 30 Oct 2024 04:20:55 +0000
Message-ID: <352189.rc1821847670@nixpkgs.nixlore.dev>
In-Reply-To: <352189.patch.92a5e138d745@nixpkgs.nixlore.dev>
References: <352189@nixpkgs.nixlore.dev> <352189.patch.92a5e138d745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352189#discussion_r1821847670
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nicegui-highcharts/default.nix b/pkgs/development/python-modules/nicegui-highcharts/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    repo = "nicegui-highcharts";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-r4X4faU7Nlq/FDbIYbTpvnC1w14XskpsNGtkEXtGrFo=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "setuptools>=30.3.0,<50" "setuptools"

```suggestion
      --replace-fail "setuptools>=30.3.0,<50" ""
```
I don't think they actually use setuptools.
https://github.com/search?q=repo%3Azauberzeug%2Fnicegui-highcharts%20setuptools&type=code
