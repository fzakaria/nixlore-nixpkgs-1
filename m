From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.relaxBuildSystemRequiresHook: init
Date: Wed, 31 Jul 2024 18:26:03 +0000
Message-ID: <331315.rc1698934885@nixpkgs.nixlore.dev>
In-Reply-To: <331315.patch.c97492174809@nixpkgs.nixlore.dev>
References: <331315@nixpkgs.nixlore.dev> <331315.patch.c97492174809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331315#discussion_r1698934885
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
> @@ -189,6 +189,19 @@ in {
>        };
>      } ./python-runtime-deps-check-hook.sh) {};
>  
> +  relaxBuildSystemRequiresHook = callPackage ({ makePythonHook, packaging, tomlkit }:
> +    makePythonHook {
> +      name = "relax-build-system-requires-hook";
> +      propagatedBuildInputs = [ packaging tomlkit ];

FTR, tomlkit in turn depends on pyyaml, pytest and poetry-core, which now risks being load-bearing for the majority of python3Packages. This is far better than introducing tomlq or dasel. :+1:
