From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.brian2: 2.7.0 -> 2.7.1
Date: Mon, 07 Oct 2024 14:03:22 +0000
Message-ID: <346322.rc1790291255@nixpkgs.nixlore.dev>
In-Reply-To: <346322.patch.0c8fd3fb97fc@nixpkgs.nixlore.dev>
References: <346322@nixpkgs.nixlore.dev> <346322.patch.0c8fd3fb97fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346322#discussion_r1790291255
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/brian2/default.nix b/pkgs/development/python-modules/brian2/default.nix
> @@ -15,22 +16,22 @@
> [...]
>      jinja2
> -    numpy
> +    numpy_2
>      pyparsing
> -    setuptools
> +    distutils
>      sympy
>    ];

```suggestion
    sympy
  ] ++ lib.optional (pythonAtLeast "3.12") distutils;
```
