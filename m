From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Wed, 03 Jul 2024 00:51:47 +0000
Message-ID: <324127.rc1663341155@nixpkgs.nixlore.dev>
In-Reply-To: <324127.patch.2900bc2f17e6@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.patch.2900bc2f17e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1663341155
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -0,0 +1,241 @@
> [...]
> +
> +    nativeBuildInputs = with python.pkgs; [
> +      pythonRelaxDepsHook
> +      poetry-core
> +      cython
> +      makeWrapper
> +    ];
> +

if we're going to have `pythonRelaxDepsHook`, might as well use it :)
```suggestion

    pythonRelaxDeps = [
      "setuptools"
      "pydantic"
    ];

    pythonRemoveDeps = [
      "opencv-python-headless"
    ];
```
