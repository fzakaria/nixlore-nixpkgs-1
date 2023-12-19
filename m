From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.rlax: fix build
Date: Tue, 19 Dec 2023 23:08:50 +0000
Message-ID: <275438.rc1432023098@nixpkgs.nixlore.dev>
In-Reply-To: <275438.patch.30535095d529@nixpkgs.nixlore.dev>
References: <275438@nixpkgs.nixlore.dev> <275438.patch.30535095d529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275438#discussion_r1432023098
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plotnine/default.nix b/pkgs/development/python-modules/plotnine/default.nix
> @@ -46,14 +50,15 @@ buildPythonPackage rec {
> [...]
>      scikit-misc
>    ];
>  
>    preCheck = ''
>      export HOME=$(mktemp -d)
> +
> +    pytest -s tests/test_geom_violin.py
> +    exit 1

looks like this needs to be removed?
