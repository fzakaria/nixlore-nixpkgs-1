From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinxcontrib-wavedrom: init at 3.0.4
Date: Tue, 31 Oct 2023 07:28:03 +0000
Message-ID: <264321.rc1377156600@nixpkgs.nixlore.dev>
In-Reply-To: <264321.patch.3d65cbd816d7@nixpkgs.nixlore.dev>
References: <264321@nixpkgs.nixlore.dev> <264321.patch.3d65cbd816d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264321#discussion_r1377156600
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-wavedrom/default.nix b/pkgs/development/python-modules/sphinxcontrib-wavedrom/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    cairosvg
> +  ];
> +
> +  # No tests included
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "sphinxcontrib.wavedrom" ];
> +

```suggestion

  pythonNamespaces = [ "sphinxcontrib" ];

```
Could you please add `pythonNamespaces`?
Without it, the sphinx version upgrade may break this package.
see more details, https://github.com/NixOS/nixpkgs/pull/259350
