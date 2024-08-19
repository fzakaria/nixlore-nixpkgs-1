From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.twisted: 24.3.0 -> 24.7.0
Date: Mon, 19 Aug 2024 10:24:24 +0000
Message-ID: <335112.rc1721566813@nixpkgs.nixlore.dev>
In-Reply-To: <335112.rc1721558300@nixpkgs.nixlore.dev>
References: <335112@nixpkgs.nixlore.dev> <335112.rc1721558300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335112#discussion_r1721566813
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiolyric/default.nix b/pkgs/development/python-modules/aiolyric/default.nix
> @@ -24,7 +25,15 @@ buildPythonPackage rec {
>      hash = "sha256-pN/F4Rdov06sm1yfJQEzmWyujWVeVU+bNGGkgnN4jYw=";
>    };
>  
> -  build-system = [ setuptools ];
> +  postPatch = ''
> +    substituteInPlace requirements_setup.txt \
> +      --replace-fail "==" ">="
> +  '';

It does, but not in the one pinned by home-assistant.
