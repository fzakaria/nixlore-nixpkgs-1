From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/by-name/{a,b,c,d}*: migrate to format = "pyproject"
Date: Thu, 03 Jul 2025 13:00:57 +0000
Message-ID: <421927.rc2182728419@nixpkgs.nixlore.dev>
In-Reply-To: <421927.patch.58f381e9f558@nixpkgs.nixlore.dev>
References: <421927@nixpkgs.nixlore.dev> <421927.patch.58f381e9f558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421927#discussion_r2182728419
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bk/bkyml/package.nix b/pkgs/by-name/bk/bkyml/package.nix
> @@ -21,9 +21,9 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>        --replace-fail "['pyscaffold>=3.0a0,<3.1a0'] + " "" \
>        --replace-fail "use_pyscaffold=True"  ""
> -    substituteInPlace src/bkyml/skeleton.py --replace-fail \
> -        "from bkyml import __version__" \
> -        "__version__ = \"${version}\""
> +    substituteInPlace src/bkyml/__init__.py \
> +      --replace-fail "from pkg_resources" "# from pkg_resources" \
> +      --replace-fail "get_distribution(dist_name).version" '"${version}"'

`__init__` is automatically imported anyways even if `__version__` was not actually used, thus requiring setuptools during runtime.
Now instead of patching the usage of `__version__` we patch the value of `__version__` itself.
