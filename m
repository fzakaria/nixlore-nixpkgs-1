From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pmdarima: fix build
Date: Sun, 29 Dec 2024 08:37:41 +0000
Message-ID: <365337.rc1899087111@nixpkgs.nixlore.dev>
In-Reply-To: <365337.rc1899083884@nixpkgs.nixlore.dev>
References: <365337@nixpkgs.nixlore.dev> <365337.rc1899083884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365337#discussion_r1899087111
X-GitHub-Login: paparodeo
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

https://github.com/alkaline-ml/pmdarima/blob/64cee30970eec69ff689e1c68a2db41613baf0c3/pyproject.toml#L2-L19
puts them as required by `build-system` and `pythonRelaxDeps` works on something else I believe.
