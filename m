From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.numpydoc: cleanup and skip failing tests
Date: Thu, 06 Feb 2025 23:49:16 +0000
Message-ID: <379945.rc1945625899@nixpkgs.nixlore.dev>
In-Reply-To: <379945.patch.a74399e7beab@nixpkgs.nixlore.dev>
References: <379945@nixpkgs.nixlore.dev> <379945.patch.a74399e7beab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379945#discussion_r1945625899
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpydoc/default.nix b/pkgs/development/python-modules/numpydoc/default.nix
> @@ -26,13 +29,13 @@ buildPythonPackage rec {
>  
>    postPatch = ''
>      substituteInPlace pyproject.toml \
> -      --replace "--cov-report=" "" \
> -      --replace "--cov=numpydoc" ""
> +      --replace-fail "--cov-report=" "" \

Please use `pytest-cov-stub`
