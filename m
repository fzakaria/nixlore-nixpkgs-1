From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jupyter-themes: init at 0.20.0
Date: Tue, 24 Jun 2025 18:40:16 +0000
Message-ID: <417866.rc2164670890@nixpkgs.nixlore.dev>
In-Reply-To: <417866.rc2164230132@nixpkgs.nixlore.dev>
References: <417866@nixpkgs.nixlore.dev> <417866.rc2164230132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417866#discussion_r2164670890
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter-themes/default.nix b/pkgs/development/python-modules/jupyter-themes/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  dependencies = [
> +    lesscpy
> +    matplotlib
> +    notebook
> +  ];
> +
> +  pythonImportsCheck = [ "jupyterthemes" ];
> +

I tried, but [the tests](https://github.com/dunovank/jupyter-themes/blob/master/tests/test_themes.py) are not written using pytest, so pytest finds nothing to test.

I also tried using nose2pytest to modernize the tests, but could not get it to work.

Actually, reading the tests more thoroughly, I don't see how they could possibly run successfully, as there are references to undefined variables (`mf`, `nf`, `tc`) in the first call to `install_themes()`...
