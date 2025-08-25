From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pan-python + pan-os-python: init at 0.25.0 + 1.12.3
Date: Mon, 25 Aug 2025 23:05:06 +0000
Message-ID: <417566.rc2299324077@nixpkgs.nixlore.dev>
In-Reply-To: <417566.patch.497dd0f8252d@nixpkgs.nixlore.dev>
References: <417566@nixpkgs.nixlore.dev> <417566.patch.497dd0f8252d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417566#discussion_r2299324077
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pan-os-python/default.nix b/pkgs/development/python-modules/pan-os-python/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  postPatch = ''
> +    # Modernize project definition
> +    substituteInPlace pyproject.toml \
> +      --replace 'poetry.masonry.api' 'poetry.core.masonry.api' \
> +      --replace 'poetry>=0.12' 'poetry-core' \
> +      --replace 'pan-python = "^0.17.0"' 'pan-python = "^0.25.0"'
> +    substituteInPlace panos/__init__.py \
> +      --replace "from distutils.version import LooseVersion" "from packaging.version import Version as LooseVersion"

`--replace` is deprecated, please use `--replace-fail`
