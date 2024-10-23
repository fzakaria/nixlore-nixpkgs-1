From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openapi-python-client: ruff is now a python library
Date: Wed, 23 Oct 2024 21:52:59 +0000
Message-ID: <350733.rc1813720298@nixpkgs.nixlore.dev>
In-Reply-To: <350733.patch.750ed01bb5b0@nixpkgs.nixlore.dev>
References: <350733@nixpkgs.nixlore.dev> <350733.patch.750ed01bb5b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350733#discussion_r1813720298
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openapi-python-client/package.nix b/pkgs/by-name/op/openapi-python-client/package.nix
> @@ -35,22 +34,24 @@ python3Packages.buildPythonApplication rec {
> [...]
> -
> -  # ruff is not packaged as a python module in nixpkgs
> -  pythonRemoveDeps = [ "ruff" ];
> +    ]
> +  );
> +  # openapi-python-client defines upper bounds to the dependencies, ruff python library is
> +  # just a simple wrapper to locate the binary. We'll remove the upper bound
> +  pythonRelaxDeps = [ "ruff" ];

cc @kalekseev

Context: https://github.com/NixOS/nixpkgs/pull/350654#issuecomment-2432656854
