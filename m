From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python312Packages.imgsize: fix build, misc. cleanup
Date: Mon, 03 Feb 2025 15:38:44 +0000
Message-ID: <378665.rc1939600920@nixpkgs.nixlore.dev>
In-Reply-To: <378665.patch.2ced75bec143@nixpkgs.nixlore.dev>
References: <378665@nixpkgs.nixlore.dev> <378665.patch.2ced75bec143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378665#discussion_r1939600920
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imgsize/default.nix b/pkgs/development/python-modules/imgsize/default.nix
> @@ -2,24 +2,57 @@
> [...]
> +    rustPlatform.maturinBuildHook
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  # override useless dev setup in conftest.py

I would rather use substituteInPlace to remove ``check_call(["maturin", "develop", "--manifest-path", ROOT / "Cargo.toml"])``
