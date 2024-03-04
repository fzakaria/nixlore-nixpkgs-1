From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.scalene: init at 1.5.38
Date: Mon, 04 Mar 2024 15:59:06 +0000
Message-ID: <293107.rc1511397321@nixpkgs.nixlore.dev>
In-Reply-To: <293107.rc1510579768@nixpkgs.nixlore.dev>
References: <293107@nixpkgs.nixlore.dev> <293107.rc1510579768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293107#discussion_r1511397321
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scalene/default.nix b/pkgs/development/python-modules/scalene/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace-warn "pynvml>=11.0.0,<11.5" "pynvml~=11.5.0"
> +    substituteInPlace requirements.txt \
> +      --replace-warn "pynvml~=11.0.0" "pynvml~=11.5.0"
> +  '';
> +

So most ideal would be to patch scalene to discover its dependencies at configure time in the usual way, then add the deps to nixpkgs and supply them as arguments as usual. Next best would be to add the deps to nixpkgs anyway and then refer to their sources, e.g.

```
postPatch = ''
  cp ${printf.src}/path/to/printf.c printf.cpp
  ...
''
```
and least optimal would be to add the dependency sources as attributes of the expression, e.g.

```
  printfSrc = fetchFromGitHub {
    ...
  };
```
and then refer to `${printfSrc}/path/to/printf.c` etc. as above.

A bit tedious but it does seem quite worthwhile since it gets away from strange unreproducible PyPI artifacts as well as vendored dependencies, and having the tests run for this package seems important as well.
