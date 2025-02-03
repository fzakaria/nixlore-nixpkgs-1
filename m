From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] python312Packages.types-lxml: fix tests
Date: Mon, 03 Feb 2025 15:40:35 +0000
Message-ID: <378668.rc1939604202@nixpkgs.nixlore.dev>
In-Reply-To: <378668.patch.0dcadc52f067@nixpkgs.nixlore.dev>
References: <378668@nixpkgs.nixlore.dev> <378668.patch.0dcadc52f067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378668#discussion_r1939604202
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/types-lxml/default.nix b/pkgs/development/python-modules/types-lxml/default.nix
> @@ -48,16 +50,18 @@ buildPythonPackage rec {
> [...]
>    pythonImportsCheck = [ "lxml-stubs" ];
>  
> +  # there may only be one conftest.py
> +  preCheck = ''
> +    rm -r tests/static
> +    mv tests/runtime/* tests/
> +    rmdir tests/runtime
> +    substituteInPlace tests/conftest.py --replace-fail '"pytest-revealtype-injector",' "" \

```suggestion
    substituteInPlace tests/conftest.py \
      --replace-fail '"pytest-revealtype-injector",' "" \
```
