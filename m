From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 20:23:55 +0000
Message-ID: <406740.rc2124860740@nixpkgs.nixlore.dev>
In-Reply-To: <406740.patch.1a098ce362ae@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.patch.1a098ce362ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2124860740
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/_rawManifests.nix b/pkgs/development/cuda-modules/packages/_rawManifests.nix
> @@ -0,0 +1,318 @@
> [...]
> +            lib.optionals (type == "directory") (
> +              lib.mapAttrsToList (name: { path, ... }: lib.optionals (lib.hasSuffix ".json" name) [ path ]) (
> +                childrenPaths path
> +              )
> +            )
> +          ) (childrenPaths root)
> +        )
> +      );

You shouldn't need to call `lib.flatten` more than once since it recursively concatenates.
