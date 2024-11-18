From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.{gdsfactory,kfactory,klayout,rectangle-packer,rectpack,ruamel-yaml-string}: init
Date: Mon, 18 Nov 2024 12:33:12 +0000
Message-ID: <355506.rc1846507546@nixpkgs.nixlore.dev>
In-Reply-To: <355506.rc1839097492@nixpkgs.nixlore.dev>
References: <355506@nixpkgs.nixlore.dev> <355506.rc1839097492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355506#discussion_r1846507546
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kfactory/default.nix b/pkgs/development/python-modules/kfactory/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +    tomli
> +    toolz
> +    typer
> +  ];
> +
> +  postInstall = ''
> +    ln -s "${klayout}/lib/pymod/klayout" "$out/lib/python$(python -V | sed -E 's/Python ([0-9]+\.[0-9]+).*/\1/')/site-packages/klayout"
> +  '';

I think it is better to install it to `$out/${python.sitePackages}/klayout` with the compile options or move it in the postInstall phase.
