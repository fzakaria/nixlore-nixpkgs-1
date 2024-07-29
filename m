From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytask: init at 0.5.1
Date: Mon, 29 Jul 2024 00:27:01 +0000
Message-ID: <321304.rc1694384860@nixpkgs.nixlore.dev>
In-Reply-To: <321304.patch.aef583fa260c@nixpkgs.nixlore.dev>
References: <321304@nixpkgs.nixlore.dev> <321304.patch.aef583fa260c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321304#discussion_r1694384860
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytask/default.nix b/pkgs/development/python-modules/pytask/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    networkx
> +    optree
> +    packaging
> +    pluggy
> +    rich
> +    sqlalchemy
> +    universal-pathlib
> +  ];

```suggestion
  ] ++ lib.optionals (pythonOlder "3.11") [
    tomli
  ];
```
https://github.com/pytask-dev/pytask/blob/b569819abde7f8f1362f95712621be2ce2346c71/pyproject.toml#L33
