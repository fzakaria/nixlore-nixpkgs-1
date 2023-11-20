From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.scikit-misc: replace ILP64 libs with LP64
Date: Mon, 20 Nov 2023 16:37:06 +0000
Message-ID: <268698.rc1399469424@nixpkgs.nixlore.dev>
In-Reply-To: <268698.patch.21c70852a03f@nixpkgs.nixlore.dev>
References: <268698@nixpkgs.nixlore.dev> <268698.patch.21c70852a03f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268698#discussion_r1399469424
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-misc/default.nix b/pkgs/development/python-modules/scikit-misc/default.nix
> @@ -25,22 +27,14 @@ buildPythonPackage rec {
> [...]
>    postPatch = ''
>      patchShebangs .
>  
>      substituteInPlace pyproject.toml \
>        --replace 'numpy==' 'numpy>='
> +
> +    # remove options that break pytest
> +    sed -i '/^addopts/d' pyproject.toml

```suggestion
    # disable coverage testing in pytest
    substituteInPlace pyproject.toml --replace 'addopts = "' '#addopts = "'
```
