From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 23:52:13 +0000
Message-ID: <406740.rc2125136573@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2124860740@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2124860740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2125136573
X-GitHub-Login: SomeoneSerge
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

> it recursively concatenates

Oh god! I now need to review all my code because I was assuming that `flatten` is like normal flatten for lists
