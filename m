From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pythonqwt: init at 0.12.7
Date: Sun, 01 Sep 2024 07:39:35 +0000
Message-ID: <327446.rc1739996023@nixpkgs.nixlore.dev>
In-Reply-To: <327446.rc1739993864@nixpkgs.nixlore.dev>
References: <327446@nixpkgs.nixlore.dev> <327446.rc1739993864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327446#discussion_r1739996023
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

> Add `meta.broken` instead.

So then Hydra will never build it, and a user who would want to use plotpy will have to rebuild all of the following packages with `numpy_2` instead of `numpy_1`:

1. `scipy`
2. `pythran`
3. `h5py`
4. `contourpy`

Does that really makes sense to you? When all of the above packages explicitly state that they support both numpy versions in runtime?
