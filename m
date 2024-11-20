From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.{gdsfactory,kfactory,klayout,rectangle-packer,rectpack,ruamel-yaml-string}: init
Date: Wed, 20 Nov 2024 19:01:21 +0000
Message-ID: <355506.rc1850837270@nixpkgs.nixlore.dev>
In-Reply-To: <355506.rc1839097492@nixpkgs.nixlore.dev>
References: <355506@nixpkgs.nixlore.dev> <355506.rc1839097492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355506#discussion_r1850837270
X-GitHub-Login: fedeinthemix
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

@natsukium I've implemented the change that you requested, but I see two disadvantages. 
* If you install `kfactory` it's because you want to work wiith `klayout`. By installing the separate python interface you end up with 2 copies of several library files taking unnecessary space.
* In addition, for the above reason, there's no guarantee that the two versions will always stay in sync.

Symlinks are heavily use in nixpkgs. Just take all the `.withPackages` implementations as examples.

Anyway, I made as you wish.
