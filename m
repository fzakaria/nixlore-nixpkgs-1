From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python311Packages: Add a few -numpy_2 packages
Date: Wed, 28 Aug 2024 12:20:56 +0000
Message-ID: <327437.rc1734576559@nixpkgs.nixlore.dev>
In-Reply-To: <327437.patch.bd5e710dcd63@nixpkgs.nixlore.dev>
References: <327437@nixpkgs.nixlore.dev> <327437.patch.bd5e710dcd63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327437#discussion_r1734576559
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -58,7 +58,7 @@ let
>    # Additional cross compilation related properties that scipy reads in scipy/meson.build
>    crossFileScipy = writeText "cross-file-scipy.conf" ''
>      [properties]
> -    numpy-include-dir = '${numpy}/${python.sitePackages}/numpy/core/include'
> +    numpy-include-dir = '${numpy}/${numpy.coreIncludeDir}'

```suggestion
    numpy-include-dir = '${numpy.coreIncludeDir}'
```
it should like this, so we should prefix coreIncludeDir with $out
