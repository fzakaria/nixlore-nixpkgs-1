From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pmdarima: fix build
Date: Sun, 29 Dec 2024 08:15:39 +0000
Message-ID: <365337.rc1899083884@nixpkgs.nixlore.dev>
In-Reply-To: <365337.patch.d158f4ba41d1@nixpkgs.nixlore.dev>
References: <365337@nixpkgs.nixlore.dev> <365337.patch.d158f4ba41d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365337#discussion_r1899083884
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pmdarima/default.nix b/pkgs/development/python-modules/pmdarima/default.nix
> @@ -14,25 +14,45 @@
> [...]
>    };
>  
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "numpy==" "numpy>=" \
> +      --replace-fail "scipy==" "scipy>=" \
> +      --replace-fail "statsmodels==" "statsmodels>="
> +  '';

Have you tried adding those to `pythonRelaxDeps = [ ]` ?
