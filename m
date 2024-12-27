From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.loguru: 0.7.2 -> 0.7.3 & cleanups
Date: Fri, 27 Dec 2024 22:17:16 +0000
Message-ID: <368660.rc1898731965@nixpkgs.nixlore.dev>
In-Reply-To: <368660.patch.01ea54baa838@nixpkgs.nixlore.dev>
References: <368660@nixpkgs.nixlore.dev> <368660.patch.01ea54baa838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368660#discussion_r1898731965
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/loguru/default.nix b/pkgs/development/python-modules/loguru/default.nix
> @@ -8,32 +8,37 @@
> [...]
>      colorama
>      freezegun
> -  ];
> +    pytest-mypy-plugins
> +  ] ++ lib.optional (pythonOlder "3.10") exceptiongroup;
>  
> -  disabledTestPaths = [
> -    "tests/test_type_hinting.py" # avoid dependency on mypy

`pytest-mypy-plugins` was used in conftest, so dependency on mypy seemed unavoidable
