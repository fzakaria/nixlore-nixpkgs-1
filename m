From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pythonqwt: init at 0.12.7
Date: Sun, 01 Sep 2024 07:45:09 +0000
Message-ID: <327446.rc1739996921@nixpkgs.nixlore.dev>
In-Reply-To: <327446.rc1739993864@nixpkgs.nixlore.dev>
References: <327446@nixpkgs.nixlore.dev> <327446.rc1739993864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327446#discussion_r1739996921
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plotpy/default.nix b/pkgs/development/python-modules/plotpy/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    cython_0
> +    setuptools
> +  ];
> +
> +  propagatedBuildInputs = [
> +    guidata
> +    # Doesn't support numpy_1
> +    numpy_2

> That's why I suggest adding a top-level package with the appropriate overrides. Call it plotpy-test if you want.

That's so weird and confusing - what would you write in the description of it? How would people understand why are there two varients of `plotpy`? Would that package propagate `numpy_2`, and `scipy` that is built against `numpy_2` etc? Why would you add it the `-test` suffix if someone can really use it in their Python development environment?
