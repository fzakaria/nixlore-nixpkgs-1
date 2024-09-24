From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.salib: init at 1.5.1
Date: Tue, 24 Sep 2024 17:47:41 +0000
Message-ID: <343803.rc1773781545@nixpkgs.nixlore.dev>
In-Reply-To: <343803.rc1772411775@nixpkgs.nixlore.dev>
References: <343803@nixpkgs.nixlore.dev> <343803.rc1772411775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343803#discussion_r1773781545
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/salib/default.nix b/pkgs/development/python-modules/salib/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +      numpy
> +      scipy
> +      matplotlib
> +      pandas
> +      multiprocess
> +      pathos
> +    ];
> +

I set `pythonImportsCheck` but i cannot set `pytestCheckHook` because it makes the build failed, it collects 0 tests (excluded in the pypi dist).

I should specify it with `doCheck = false` (`pythonImportsCheck` will still be executed).
