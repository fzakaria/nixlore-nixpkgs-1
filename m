From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.{gdsfactory,kfactory,klayout,rectangle-packer,rectpack,ruamel-yaml-string}: init
Date: Tue, 19 Nov 2024 06:35:00 +0000
Message-ID: <355506.rc1847718124@nixpkgs.nixlore.dev>
In-Reply-To: <355506.rc1839097492@nixpkgs.nixlore.dev>
References: <355506@nixpkgs.nixlore.dev> <355506.rc1839097492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355506#discussion_r1847718124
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

This is not possible as `klayout` is not a python package, but a GTK application providing a python interface, and it expects its python modules to be at that location.
