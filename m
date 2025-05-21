From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golly: fix build on darwin
Date: Wed, 21 May 2025 19:12:10 +0000
Message-ID: <409514.rc2100989209@nixpkgs.nixlore.dev>
In-Reply-To: <409514.patch.9be97d3de7ee@nixpkgs.nixlore.dev>
References: <409514@nixpkgs.nixlore.dev> <409514.patch.9be97d3de7ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409514#discussion_r2100989209
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/golly/default.nix b/pkgs/applications/science/misc/golly/default.nix
> @@ -35,24 +36,45 @@ stdenv.mkDerivation rec {
> [...]
> +      sed -e 's@PYTHON_SHLIB@${python3}/lib/libpython3.so@' -i wxprefs.cpp
>  
> -    grep /lib/libpython wxprefs.cpp
> -  '';
> +      # Use CXX from environment, falling back to g++ if not set.
> +      sed -i "s|^CXXC = g++|CXXC = \$(CXX)|g" makefile-gtk
> +    ''
> +    + lib.optionalString stdenv.isDarwin ''

```suggestion
    + lib.optionalString stdenv.hostPlatform.isDarwin ''
```
