From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.rlax: fix build
Date: Tue, 09 Jan 2024 15:30:27 +0000
Message-ID: <275438.rc1446244392@nixpkgs.nixlore.dev>
In-Reply-To: <275438.rc1432023098@nixpkgs.nixlore.dev>
References: <275438@nixpkgs.nixlore.dev> <275438.rc1432023098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275438#discussion_r1446244392
X-GitHub-Login: GaetanLepage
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

Yes, this was for debugging.
