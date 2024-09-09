From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.blis: 0.7.11 -> 1.0.0
Date: Mon, 09 Sep 2024 07:15:28 +0000
Message-ID: <333221.rc1749691396@nixpkgs.nixlore.dev>
In-Reply-To: <333221.rc1737995289@nixpkgs.nixlore.dev>
References: <333221@nixpkgs.nixlore.dev> <333221.rc1737995289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333221#discussion_r1749691396
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blis/default.nix b/pkgs/development/python-modules/blis/default.nix
> @@ -3,46 +3,54 @@
> [...]
>      setuptools
> -    cython_0
> +    cython
> +    numpy
>    ];
> 
> -  propagatedBuildInputs = [ numpy ];
> +  dependencies = [ numpy ];

> > you'd get the host's Numpy available anyway, so there is no need for numpy in the `build-system` list IMO.
> 
> There is because in the future `dependencies` might not be available at build time in order to reduce the number of rebuilds cause by updates, overrides, etc.

I support this motivation and this goal, but in this case, due to the goal of upstream's `import numpy` in `setup.py`, it is completely incorrect to add `numpy` to `build-system`, but rather you should patch (downstream or upstream) the file to support specifying manually the host machine's Numpy headers.
