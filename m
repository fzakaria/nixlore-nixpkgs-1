From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.relaxBuildSystemRequiresHook: init
Date: Fri, 09 Aug 2024 14:35:09 +0000
Message-ID: <331315.rc1711583917@nixpkgs.nixlore.dev>
In-Reply-To: <331315.rc1698934885@nixpkgs.nixlore.dev>
References: <331315@nixpkgs.nixlore.dev> <331315.rc1698934885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331315#discussion_r1711583917
X-GitHub-Login: natsukium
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

tomlkit is recommended for editing existing toml.
Also, poetry-core is the only dependency when tests are disabled.

> The [TOML Kit package](https://pypi.org/project/tomlkit/) is a style-preserving TOML library with both read and write capability. It is a recommended replacement for this module for editing already existing TOML files.

https://docs.python.org/3/library/tomllib.html
