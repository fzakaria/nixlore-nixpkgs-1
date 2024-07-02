From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dep-tree: init at 0.20.3
Date: Tue, 02 Jul 2024 22:21:50 +0000
Message-ID: <319146.rc1663228265@nixpkgs.nixlore.dev>
In-Reply-To: <319146.rc1663180255@nixpkgs.nixlore.dev>
References: <319146@nixpkgs.nixlore.dev> <319146.rc1663180255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319146#discussion_r1663228265
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dep-tree/package.nix b/pkgs/by-name/de/dep-tree/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +      sha256 = "sha256-76ib8KMjTS2iUOwkQYCsoeL3GwBaA/MRQU2eGjJEpOo=";
> +    };
> +  };
> +in
> +buildGoModule (let
> +  testFarm = linkFarm "dep-tree_testDeps-farm"
> +    (builtins.attrValues
> +      (builtins.mapAttrs (name: value: { name = name; path = value; }) testDeps));

oooo nice.

Ok. So what I take from these 2 reviews is the following. This linkFarm thing, hash instead of sha256, get rid of the rec, and fix the spacing. Will ammend them into the commit with the package
