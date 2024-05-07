From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages: Add firstAvailableOnHost function
Date: Tue, 07 May 2024 15:35:40 +0000
Message-ID: <304316.rc1592695011@nixpkgs.nixlore.dev>
In-Reply-To: <304316.patch.467c84f1105f@nixpkgs.nixlore.dev>
References: <304316@nixpkgs.nixlore.dev> <304316.patch.467c84f1105f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304316#discussion_r1592695011
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18084,11 +18085,23 @@ with pkgs;
> [...]
> +    let platforms = lib.unique (lib.concatMap (p: p.meta.platforms) packages);
> +    in let firstAvailable =
> +         lib.findFirst (lib.meta.availableOn stdenv.hostPlatform)
> +                       (let p = lib.head packages;
> +                            name = p.pname or p.name;
> +                        in (throw "${name} not supported on ${stdenv.hostPlatform.system}"))
> +                       packages;
> +       in lib.recursiveUpdate firstAvailable { meta.platforms = platforms; };

We would also need to do something about badPlatforms.  Currently if both packages have the same badPlatforms that information would be incorrectly discarded.
