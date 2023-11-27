From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.python-lsp-ruff: 1.6.0 -> 2.0.0
Date: Mon, 27 Nov 2023 14:28:43 +0000
Message-ID: <270201.rc1406247108@nixpkgs.nixlore.dev>
In-Reply-To: <270201.patch.43326297e35e@nixpkgs.nixlore.dev>
References: <270201@nixpkgs.nixlore.dev> <270201.patch.43326297e35e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270201#discussion_r1406247108
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-lsp-ruff/default.nix b/pkgs/development/python-modules/python-lsp-ruff/default.nix
> @@ -27,13 +29,23 @@ buildPythonPackage rec {
> [...]
> +    ruff
> +  ];
> +
> +  disabledTests = [
> +    # Checks if `ruff` is in PATH which actually contains `/nix/store/xxx-ruff-0.1.6/bin/ruff`.
> +    # The match thus fail.
> +    "test_ruff_config_param"
> +  ];

```suggestion
```
