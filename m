From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.bx-python: Drop nose dependency; modernize
Date: Mon, 29 Jul 2024 15:14:05 +0000
Message-ID: <330744.rc1695415067@nixpkgs.nixlore.dev>
In-Reply-To: <330744.rc1694989946@nixpkgs.nixlore.dev>
References: <330744@nixpkgs.nixlore.dev> <330744.rc1694989946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330744#discussion_r1695415067
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bx-python/default.nix b/pkgs/development/python-modules/bx-python/default.nix
> @@ -2,38 +2,51 @@
> [...]
> -    hash = "sha256-evhxh/cCZFSK6EgMu7fC9/ZrPd2S1fZz89ItGYrHQck=";
> +    hash = "sha256-ZpZjh7OXdUY7rd692h7VYHzC3qCrDKFme6r+wuG7GP4=";
>    };
>  
> -  nativeBuildInputs = [ cython ];
> +  postPatch = ''
> +    substituteInPlace pytest.ini \
> +      --replace-fail "--doctest-cython" ""

pytest-cython, which provides that option, isn't packaged.
