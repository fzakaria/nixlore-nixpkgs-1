From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] python3.pkgs.pythonRuntimeDepsCheckHook: init
Date: Fri, 01 Dec 2023 16:57:58 +0000
Message-ID: <270457.rc1412363401@nixpkgs.nixlore.dev>
In-Reply-To: <270457.rc1412303148@nixpkgs.nixlore.dev>
References: <270457@nixpkgs.nixlore.dev> <270457.rc1412303148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270457#discussion_r1412363401
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyarr/default.nix b/pkgs/development/python-modules/pyarr/default.nix
> @@ -1,25 +1,48 @@
> [...]
> +    repo = "pyarr";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-yvlDnAjmwDNdU1SWHGVrmoD3WHwrNt7hXoNNPo1hm1w=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace "poetry.masonry" "poetry.core.masonry"

Applied
