From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python312Packages.dask: 2024.12.1 -> 2025.1.0; various fixes
Date: Tue, 11 Feb 2025 21:14:19 +0000
Message-ID: <381082.rc1951612772@nixpkgs.nixlore.dev>
In-Reply-To: <381082.patch.613ad1c292b9@nixpkgs.nixlore.dev>
References: <381082@nixpkgs.nixlore.dev> <381082.patch.613ad1c292b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381082#discussion_r1951612772
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask/default.nix b/pkgs/development/python-modules/dask/default.nix
> @@ -27,168 +26,127 @@
> [...]
> +      --replace-fail "import versioneer" "" \
> +      --replace-fail "version=versioneer.get_version()," "version='${version}'," \
> +      --replace-fail "cmdclass=versioneer.get_cmdclass()," ""
> +
> +    substituteInPlace pyproject.toml \
> +      --replace-fail ', "versioneer[toml]==0.29"' "" \
> +      --replace-fail " --durations=10" "" \
> +      --replace-fail " --cov-config=pyproject.toml" "" \

Use `pytest-cov-stub`
