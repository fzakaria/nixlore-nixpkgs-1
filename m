From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymanopt: 2.2.0 -> 2.2.0-unstable-2024-07-10
Date: Sat, 24 Aug 2024 09:17:47 +0000
Message-ID: <336807.rc1729854320@nixpkgs.nixlore.dev>
In-Reply-To: <336807.patch.7c796f844574@nixpkgs.nixlore.dev>
References: <336807@nixpkgs.nixlore.dev> <336807.patch.7c796f844574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336807#discussion_r1729854320
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymanopt/default.nix b/pkgs/development/python-modules/pymanopt/default.nix
> @@ -8,20 +8,28 @@
> [...]
>  
> +  preConfigure = ''
> +    substituteInPlace pyproject.toml --replace-fail "\"pip==22.3.1\"," ""
> +  '';
> +
> +  nativeBuildInputs = [
> +    setuptools-scm
> +  ];

```suggestion
  build-system = [
    setuptools-scm
  ];
```
