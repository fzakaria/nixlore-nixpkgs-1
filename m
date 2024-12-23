From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pmdarima: fix build
Date: Mon, 23 Dec 2024 03:05:09 +0000
Message-ID: <365337.rc1895189362@nixpkgs.nixlore.dev>
In-Reply-To: <365337.patch.d158f4ba41d1@nixpkgs.nixlore.dev>
References: <365337@nixpkgs.nixlore.dev> <365337.patch.d158f4ba41d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365337#discussion_r1895189362
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pmdarima/default.nix b/pkgs/development/python-modules/pmdarima/default.nix
> @@ -14,25 +14,38 @@
> [...]
>    version = "2.0.4";
> -  format = "setuptools";
> +  pyproject = true;
>  
> -  disabled = pythonOlder "3.7";
> +  build-system = [
> +    setuptools
> +  ];

This should be near nativeBuildInputs and dependencies.
