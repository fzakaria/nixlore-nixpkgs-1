From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] brainflow: init at 5.12.1
Date: Thu, 04 Jul 2024 01:00:14 +0000
Message-ID: <303718.rc1664951242@nixpkgs.nixlore.dev>
In-Reply-To: <303718.r2157706774@nixpkgs.nixlore.dev>
References: <303718@nixpkgs.nixlore.dev> <303718.r2157706774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303718#discussion_r1664951242
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/brainflow/default.nix b/pkgs/development/python-modules/brainflow/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    }))
> +    setuptools
> +  ];
> +
> +  buildInputs = [ brainflow ];
> +
> +  postInstall = ''
> +    mkdir -p "$out/lib/$(ls $out/lib)/site-packages/${brainflow.pname}/lib/"

```suggestion
    mkdir -p "$out/${python.sitePackages}/brainflow/lib/"
```
Please don't use `pname` here.
It will break if pname is changed by override or similar.
